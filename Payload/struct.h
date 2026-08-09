#ifndef DEFPARAMS
#define DEFPARAMS

#include <stdint.h>

// ---------------------------------------------------------------------------
// pdr6 embedded configuration (patched into payload.bin by the web backend)
// ---------------------------------------------------------------------------

// Marker that the backend searches for inside the compiled payload.bin.
// Layout in .data: [7-byte magic][1-byte version][JSON bytes][0x00 ...]
#define PDR6_CONFIG_MAGIC    "PDR6CFG"
#define PDR6_CONFIG_VERSION  0x01
#define PDR6_CONFIG_SIZE     0x1000
#define PDR6_CONFIG_OFFSET   8                     // magic + version bytes
#define PDR6_CONFIG_MAX      (PDR6_CONFIG_SIZE - PDR6_CONFIG_OFFSET - 1)

// ---------------------------------------------------------------------------
// pdr6 local execution bridge (loopback interface on the PS4 itself)
// ---------------------------------------------------------------------------

// 127.0.0.1
#define PDR6_LOOPBACK_IP     0x0100007F            // htonl(0x7f000001) on LE
#define PDR6_LOOPBACK_PORT   9091                  // htons() applied at use

// Commands spoken over the loopback socket
#define PDR6_CMD_INSTALL     0x50445236            // "PDR6"
#define PDR6_CMD_QUIT        0x51554954            // "QUIT"
#define PDR6_RSP_OK          1
#define PDR6_RSP_FAIL        0

// On-device storage path (forced). Overridable at compile time for testing.
#ifndef PDR6_DATA_DIR
#define PDR6_DATA_DIR        "/data/pdr6/"
#endif
#ifndef PDR6_CONFIG_FILE
#define PDR6_CONFIG_FILE     "/data/pdr6/config.json"
#endif

// ---------------------------------------------------------------------------
// Parsed configuration
// ---------------------------------------------------------------------------

#define PDR6_URL_MAX   0x800
#define PDR6_NAME_MAX  0x400
#define PDR6_ID_MAX    0x100
#define PDR6_TYPE_MAX  0x20

struct pdr6_config {
	char url[PDR6_URL_MAX];
	char name[PDR6_NAME_MAX];
	char id[PDR6_ID_MAX];
	char pkg_type[PDR6_TYPE_MAX];
	uint64_t size;
};

// ---------------------------------------------------------------------------
// BGFT (background download) API (unchanged from the original project)
// ---------------------------------------------------------------------------

enum bgft_task_option_t {
	BGFT_TASK_OPTION_NONE = 0x0,
	BGFT_TASK_OPTION_DELETE_AFTER_UPLOAD = 0x1,
	BGFT_TASK_OPTION_INVISIBLE = 0x2,
	BGFT_TASK_OPTION_ENABLE_PLAYGO = 0x4,
	BGFT_TASK_OPTION_FORCE_UPDATE = 0x8,
	BGFT_TASK_OPTION_REMOTE = 0x10,
	BGFT_TASK_OPTION_COPY_CRASH_REPORT_FILES = 0x20,
	BGFT_TASK_OPTION_DISABLE_INSERT_POPUP = 0x40,
	BGFT_TASK_OPTION_DISABLE_CDN_QUERY_PARAM = 0x10000,
};

struct bgft_download_param {
	int user_id;
	int entitlement_type;
	const char* id;
	const char* content_url;
	const char* content_ex_url;
	const char* content_name;
	const char* icon_path;
	const char* sku_id;
	enum bgft_task_option_t option;
	const char* playgo_scenario_id;
	const char* release_date;
	const char* package_type;
	const char* package_sub_type;
	unsigned long package_size;
};

#define BGFT_INVALID_TASK_ID (-1)
#define ORBIS_KERNEL_PRIO_FIFO_NORMAL  0x2BC

typedef struct OrbisUserServiceInitializeParams {
	uint32_t priority;
} OrbisUserServiceInitializeParams;

struct bgft_init_params {
	void* mem;
	unsigned long size;
};

void* dlopen(const char*, int);
void* dlsym(void*, const char*);

// ---------------------------------------------------------------------------
// pdr6 module entry points
// ---------------------------------------------------------------------------

// Install handler used by the local service. Returns PDR6_RSP_OK/FAIL.
typedef int (*pdr6_install_fn)(void);

// info.c
int pdr6_local_service_prepare(void);
int pdr6_local_service_run(int srv_fd, pdr6_install_fn install_handler);
int pdr6_bridge_open(void);
int pdr6_bridge_request(int sock, uint32_t cmd, const char* json, uint32_t json_len);
int pdr6_bridge_send(uint32_t cmd, const char* json, uint32_t json_len);
int pdr6_save_config(const char* json);
int pdr6_load_config(struct pdr6_config* out);

// json.c
int pdr6_parse_json(const char* json, struct pdr6_config* out);

// config.c
int pdr6_extract_embedded_config(char* out, int max);

#endif
