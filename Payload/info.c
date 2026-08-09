#include <sys/types.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <unistd.h>
#include <fcntl.h>
#include <sys/stat.h>
#include <string.h>
#include "struct.h"

// ---------------------------------------------------------------------------
// pdr6 on-device storage: /data/pdr6/
// ---------------------------------------------------------------------------

int pdr6_save_config(const char* json)
{
	mkdir(PDR6_DATA_DIR, 0777);

	int fd = open(PDR6_CONFIG_FILE, O_WRONLY | O_CREAT | O_TRUNC, 0777);
	if (fd < 0)
		return -1;

	int len = (int)strlen(json);
	int written = 0;
	while (written < len)
	{
		ssize_t w = write(fd, json + written, len - written);
		if (w <= 0)
			break;
		written += (int)w;
	}

	close(fd);
	return (written == len) ? 0 : -1;
}

int pdr6_load_config(struct pdr6_config* out)
{
	char json[PDR6_CONFIG_MAX + 1];
	int fd = open(PDR6_CONFIG_FILE, O_RDONLY, 0);
	if (fd < 0)
		return -1;

	ssize_t len = read(fd, json, PDR6_CONFIG_MAX);
	close(fd);
	if (len <= 0)
		return -1;

	json[len] = 0;
	return pdr6_parse_json(json, out);
}

// ---------------------------------------------------------------------------
// Small socket helpers
// ---------------------------------------------------------------------------

static int read_exact(int sock, void* buffer, int size)
{
	char* p = (char*)buffer;
	int total = 0;
	while (total < size)
	{
		ssize_t r = read(sock, p + total, size - total);
		if (r <= 0)
			return -1;
		total += (int)r;
	}
	return 0;
}

static int write_exact(int sock, const void* buffer, int size)
{
	const char* p = (const char*)buffer;
	int total = 0;
	while (total < size)
	{
		ssize_t w = write(sock, p + total, size - total);
		if (w <= 0)
			return -1;
		total += (int)w;
	}
	return 0;
}

// ---------------------------------------------------------------------------
// Local execution bridge
//
// A TCP service bound to 127.0.0.1 so that every install request is received
// and answered entirely inside the console (loopback). This bypasses the fact
// that an external site cannot reach the internal IP of the device.
// ---------------------------------------------------------------------------

int pdr6_local_service_prepare(void)
{
	int srv = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
	if (srv < 0)
		return -1;

	struct sockaddr_in addr;
	memset(&addr, 0, sizeof(addr));
	addr.sin_family = AF_INET;
	addr.sin_addr.s_addr = PDR6_LOOPBACK_IP;   // 127.0.0.1
	addr.sin_port = htons(PDR6_LOOPBACK_PORT);

	if (bind(srv, (struct sockaddr*)&addr, sizeof(addr)) < 0)
	{
		close(srv);
		return -1;
	}

	if (listen(srv, 8) < 0)
	{
		close(srv);
		return -1;
	}

	return srv;
}

// Opens a loopback connection to the local service (the "bridge" side).
int pdr6_bridge_open(void)
{
	struct sockaddr_in conn_info = {
		.sin_family = AF_INET,
		.sin_addr = {.s_addr = PDR6_LOOPBACK_IP},
		.sin_port = htons(PDR6_LOOPBACK_PORT),
	};

	int sock = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
	if (sock < 0)
		return -1;

	if (connect(sock, (struct sockaddr*)&conn_info, sizeof(conn_info)) < 0)
	{
		close(sock);
		return -1;
	}

	return sock;
}

// Sends one request over a bridge socket.
// Protocol: [uint32 cmd][uint32 json_len][json bytes (only for INSTALL)]
int pdr6_bridge_request(int sock, uint32_t cmd, const char* json, uint32_t json_len)
{
	if (write_exact(sock, &cmd, 4) < 0)
		return -1;

	if (cmd == PDR6_CMD_INSTALL)
	{
		if (write_exact(sock, &json_len, 4) < 0)
			return -1;
		if (json != NULL && json_len > 0)
		{
			if (write_exact(sock, json, json_len) < 0)
				return -1;
		}
	}

	return 0;
}

// Fire-and-forget helper used by the payload bootstrap.
int pdr6_bridge_send(uint32_t cmd, const char* json, uint32_t json_len)
{
	int sock = pdr6_bridge_open();
	if (sock < 0)
		return -1;
	int rc = pdr6_bridge_request(sock, cmd, json, json_len);
	close(sock);
	return rc;
}

// Accept-loop of the local service. Processes PDR6_CMD_INSTALL requests through
// |install_handler| and PDR6_CMD_QUIT to shut down. Returns 0 on graceful exit.
int pdr6_local_service_run(int srv_fd, pdr6_install_fn install_handler)
{
	int running = 1;
	while (running)
	{
		int cli = accept(srv_fd, NULL, NULL);
		if (cli < 0)
			continue;

		uint32_t cmd = 0;
		uint32_t status = PDR6_RSP_FAIL;
		if (read_exact(cli, &cmd, 4) == 0)
		{
			if (cmd == PDR6_CMD_INSTALL)
			{
				uint32_t json_len = 0;
				if (read_exact(cli, &json_len, 4) == 0 &&
				    json_len > 0 && json_len < PDR6_CONFIG_MAX)
				{
					char tmp[PDR6_CONFIG_MAX + 1];
					if (read_exact(cli, tmp, json_len) == 0)
					{
						tmp[json_len] = 0;
						pdr6_save_config(tmp);
					}
				}

				if (install_handler != NULL)
					status = install_handler();
			}
			else if (cmd == PDR6_CMD_QUIT)
			{
				status = PDR6_RSP_OK;
				running = 0;
			}
		}

		write_exact(cli, &status, 4);
		close(cli);
	}

	close(srv_fd);
	return 0;
}
