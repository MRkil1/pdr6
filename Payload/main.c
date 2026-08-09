#include <stddef.h>
#include <sys/mman.h>
#include <string.h>
#include "ps4-libjbc/jailbreak.h"
#include "struct.h"

asm("clear_stack:\nmov $0x800,%ecx\nxor %rax, %rax\n.L1:\npush %rax\nloop .L1\nadd $0x4000,%rsp\nret");
void clear_stack(void);

void int32ToHex(int32_t Value, char* Hex)
{
	Hex[0] = '0';
	Hex[1] = 'x';

	for (int i = 7, x = 2; i >= 0; i--, x++) {
		int BytePart = (Value >> (4 * i)) & 0x0F;
		if (BytePart < 10)
			Hex[x] = '0' + BytePart;
		else
			Hex[x] = 'A' + (BytePart - 10);
	}

	Hex[10] = 0;
}

void concat(const char* StringA, const char* StringB, char* Output) {
	int Offset = 0;
	for (int i = 0; StringA[i] != 0; i++) {
		Output[Offset++] = StringA[i];
	}
	for (int i = 0; StringB[i] != 0; i++) {
		Output[Offset++] = StringB[i];
	}

	Output[Offset] = 0;
}

// ---------------------------------------------------------------------------
// BGFT API (resolved at runtime through dlopen)
// ---------------------------------------------------------------------------

static int (*f_bgft_register)(struct bgft_download_param*, int*) = NULL;
static int (*f_bgft_debug_register)(struct bgft_download_param*, int*) = NULL;
static int (*f_bgft_start)(int) = NULL;

static void (*f_notify)(int, const char*) = NULL;

static int g_install_status = PDR6_RSP_FAIL;
static int g_uid = 0;

static void notify(const char* text)
{
	if (f_notify != NULL)
		f_notify(222, text);
}

// ---------------------------------------------------------------------------
// Install handler executed by the local loopback service.
// Reads the config JSON from /data/pdr6/ and hands it to BGFT.
// ---------------------------------------------------------------------------

static int install_handler(void)
{
	struct pdr6_config cfg;
	if (pdr6_load_config(&cfg) != 0)
	{
		notify("pdr6: cannot read /data/pdr6/config.json");
		return PDR6_RSP_FAIL;
	}

	struct bgft_download_param bgft_params = {
		.user_id = g_uid,
		.entitlement_type = 5,
		.id = cfg.id,
		.content_url = cfg.url,
		.content_ex_url = "",
		.content_name = cfg.name,
		.icon_path = "",
		.sku_id = "",
		.release_date = "",
		.package_type = cfg.pkg_type,
		.package_sub_type = "",
		.playgo_scenario_id = "0",
		.option = BGFT_TASK_OPTION_DISABLE_CDN_QUERY_PARAM,
		.package_size = (unsigned long)cfg.size,
	};

	// One package per run: register once, start once. Never re-register the
	// same package — some firmwares auto-start the task on registration, so a
	// failed start call would make a second register return
	// SCE_BGFT_ERROR_INTERNAL (0x80990008).
	int task = BGFT_INVALID_TASK_ID;
	int rv = f_bgft_register(&bgft_params, &task);

	// Mirror the original DPI: if the regular path did not produce a usable
	// task (or it claimed the package is already installed), give the debug
	// registration API a chance — needed for patch-type packages.
	if (task == BGFT_INVALID_TASK_ID || rv == 0x80990088)
		rv = f_bgft_debug_register(&bgft_params, &task);

	if (task != BGFT_INVALID_TASK_ID)
	{
		// The task is registered and queued. The start call may report an
		// error even though the download begins (auto-start), so do not treat
		// it as a failure.
		if (f_bgft_start(task) == 0)
			return PDR6_RSP_OK;

		notify("pdr6: task registered; the download should begin shortly.");
		return PDR6_RSP_OK;
	}

	if (rv == 0x80990086)
	{
		notify("pdr6: BGFT 0x80990086\nEnsure that there are no old downloads in the notification list.");
		return PDR6_RSP_FAIL;
	}

	if (rv == 0x80990088)
	{
		notify("pdr6: Package Already Installed!");
		return PDR6_RSP_FAIL;
	}

	if (rv == 0x80990039 || rv == 0x80A30026)
	{
		notify("pdr6: Insufficient storage space.\nPlease free up space on your hard drive.");
		return PDR6_RSP_FAIL;
	}

	if (rv == 0x80990085)
	{
		notify("pdr6: Insufficient storage space.\nPlease free up non fragmented space on your hard drive.");
		return PDR6_RSP_FAIL;
	}

	if (rv == 0x80990008)
	{
		notify("pdr6: BGFT 0x80990008 (internal error)\nA task for this package already exists in the download list.\nCheck the Notifications; if it is stuck, clear it or restart the console.");
		return PDR6_RSP_FAIL;
	}

	if (rv == 0x80990033)
	{
		notify("pdr6: BGFT 0x80990033 (HTTP unacceptable extension)\nThe package URL must end with .pkg — check /data/pdr6/config.json and retry.");
		return PDR6_RSP_FAIL;
	}

	char err[0x200] = "\x0";
	char errCode[0x20] = "\x0";
	int32ToHex(rv, (char*)&errCode);
	concat("pdr6: BGFT Error ", errCode, (char*)err);
	notify(err);
	return PDR6_RSP_FAIL;
}

// ---------------------------------------------------------------------------
// Entry point
// ---------------------------------------------------------------------------

int main()
{
	struct jbc_cred cred;
	jbc_get_cred(&cred);
	jbc_jailbreak_cred(&cred);

	cred.jdir = 0;
	cred.sceProcType = 0x3800000000000010;
	cred.sonyCred = 0x40001c0000000000;
	cred.sceProcCap = 0x900000000000ff00;
	jbc_set_cred(&cred);

	clear_stack();

	void* libSceSysUtil = dlopen("/system/common/lib/libSceSysUtil.sprx", 0);
	f_notify = dlsym(libSceSysUtil, "sceSysUtilSendSystemNotificationWithText");

	void* usrsrv = dlopen("/system/common/lib/libSceUserService.sprx", 0);
	int(*sceUserServiceInitialize)(OrbisUserServiceInitializeParams*) = dlsym(usrsrv, "sceUserServiceInitialize");
	int(*sceUserServiceGetForegroundUser)(int*) = dlsym(usrsrv, "sceUserServiceGetForegroundUser");
	int(*sceUserServiceTerminate)(void) = dlsym(usrsrv, "sceUserServiceTerminate");

	void* bgft = dlopen("/system/common/lib/libSceBgft.sprx", 0);
	int(*sceBgftInitialize)(struct bgft_init_params*) = dlsym(bgft, "sceBgftServiceIntInit");
	f_bgft_register = dlsym(bgft, "sceBgftServiceDownloadRegisterTask");
	f_bgft_debug_register = dlsym(bgft, "sceBgftServiceIntDebugDownloadRegisterPkg");
	f_bgft_start = dlsym(bgft, "sceBgftServiceIntDownloadStartTask");

	clear_stack();

	// -------------------------------------------------------------------
	// 1. Extract the embedded config (patched by the backend) and persist it
	//    on the console under /data/pdr6/config.json
	// -------------------------------------------------------------------

	char json[PDR6_CONFIG_MAX + 1];
	int json_len = pdr6_extract_embedded_config(json, sizeof(json));

	if (json_len <= 0)
	{
		notify("pdr6: embedded config not found (payload was not patched)");
		return -1;
	}

	if (pdr6_save_config(json) != 0)
	{
		notify("pdr6: cannot write /data/pdr6/config.json");
		return -1;
	}

	// -------------------------------------------------------------------
	// 2. User service / AppInstUtil / BGFT initialization
	// -------------------------------------------------------------------

	struct OrbisUserServiceInitializeParams init_params = {
		.priority = ORBIS_KERNEL_PRIO_FIFO_NORMAL
	};

	int uid = 0;
	sceUserServiceInitialize(&init_params);
	sceUserServiceGetForegroundUser(&uid);
	sceUserServiceTerminate();
	g_uid = uid;

	void* libSceAppInstUtil = dlopen("/system/common/lib/libSceAppInstUtil.sprx", 0);
	int(*sceAppInstUtilInitialize)(void) = dlsym(libSceAppInstUtil, "sceAppInstUtilInitialize");

	int rv = sceAppInstUtilInitialize();
	if (rv)
	{
		char err[0x200] = "\x0";
		char errCode[0x20] = "\x0";
		int32ToHex(rv, (char*)&errCode);
		concat("pdr6: App Inst Util Error ", errCode, (char*)err);
		notify(err);
		return -1;
	}

	struct bgft_init_params ip = {
		.mem = mmap(NULL, 0x100000, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0),
		.size = 0x100000,
	};

	rv = sceBgftInitialize(&ip);
	if (rv && rv != 0x80990001)
	{
		char err[0x200] = "\x0";
		char errCode[0x20] = "\x0";
		int32ToHex(rv, (char*)&errCode);
		concat("pdr6: BGFT Init Failed ", errCode, (char*)err);
		notify(err);
		return -1;
	}

	// -------------------------------------------------------------------
	// 3. Local execution bridge
	//
	//    Open a server bound to 127.0.0.1, then hand the install request to it
	//    through the loopback interface. Every piece of the install logic runs
	//    inside the console with no dependency on any external server. The
	//    requests are queued before the accept loop starts, so the single
	//    service thread can process them deterministically (INSTALL first,
	//    then QUIT to stop the service).
	// -------------------------------------------------------------------

	int srv = pdr6_local_service_prepare();
	if (srv < 0)
	{
		notify("pdr6: cannot open local service on 127.0.0.1");
		return -1;
	}

	// The service accepts exactly one command per connection, so the install
	// and the shutdown are submitted on two separate bridge connections. Both
	// complete at the kernel level before the accept loop runs.
	int bridge_install = pdr6_bridge_open();
	if (bridge_install < 0)
	{
		notify("pdr6: loopback bridge failed");
		close(srv);
		return -1;
	}

	if (pdr6_bridge_request(bridge_install, PDR6_CMD_INSTALL, NULL, 0) < 0)
	{
		notify("pdr6: loopback bridge send failed");
		close(bridge_install);
		close(srv);
		return -1;
	}

	int bridge_quit = pdr6_bridge_open();
	if (bridge_quit >= 0)
		pdr6_bridge_request(bridge_quit, PDR6_CMD_QUIT, NULL, 0);

	rv = pdr6_local_service_run(srv, install_handler);

	if (bridge_quit >= 0)
		close(bridge_quit);
	close(bridge_install);

	if (g_install_status == PDR6_RSP_OK)
		notify("pdr6: Package registered with BGFT!\nThe PS4 is downloading it now.");
	else
		notify("pdr6: Installation failed.");

	return 0;
}
