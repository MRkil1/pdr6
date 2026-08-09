# pdr6 — Self-contained Direct PKG Installer for PS4

`pdr6` is a re-engineering of the payload side of
[DirectPackageInstaller](https://github.com/marcussacana/DirectPackageInstaller).
The compiled **payload is fully self-contained**: once it lands on the console it
performs every step of the install *on the PS4 itself*, over the loopback
interface, with no PC or external server involved in the process.

## How it differs from the original

| | Original DPI payload | pdr6 |
|---|---|---|
| Config source | connects **back to the PC** to receive URL/name/id/size | config is **embedded** into `payload.bin` before sending |
| Install trigger | PC keeps a TCP server and pushes packages | payload opens a local service on `127.0.0.1:9091` and drives itself through the **loopback bridge** |
| Temp / config storage | `/user/data/tmp_*` | **forced** to `/data/pdr6/` (`/data/pdr6/config.json`) |
| External dependency at runtime | PC must stay online | none — the console handles everything internally |

## Architecture

```
Browser (web UI) — opened IN the PS4 browser
   │  POST /api/payload {url, ...}   (to the Node.js backend)
   ▼
Node.js backend
   │  1. builds JSON config
   │  2. patches it into payload.bin  (PDR6CFG marker in .data)
   │  3. returns the patched bytes (application/octet-stream)
   ▼
Browser (still on the PS4)
   │  POST http://127.0.0.1:9090   ← the page itself delivers the payload
   ▼
PS4 — GoldHEN BinLoader (port 9090, loopback-only)
   │  executes the payload
   ▼
Payload (inside the console)
   │  1. jailbreaks, resolves BGFT API
   │  2. extracts the embedded JSON → writes /data/pdr6/config.json
   │  3. opens a TCP service on 127.0.0.1:9091  (loopback)
   │  4. connects back to 127.0.0.1:9091 and submits the INSTALL request
   │  5. service reads /data/pdr6/config.json and registers the BGFT task
   ▼
PS4 downloads the PKG directly from its source (Direct Download Mode)
```

Because every request/response happens over `127.0.0.1`, the payload bypasses
the fact that an external site can never reach the console's internal IP.

### Why the page must be opened in the PS4 browser

GoldHEN's BinLoader server on port `9090` only listens on the console's
**loopback** interface — it is never reachable from another machine on the LAN
(connecting to the PS4's LAN IP on 9090 returns `ECONNREFUSED`). The PS4 must
therefore receive the payload on `127.0.0.1`, which is only possible from
something running *on the console itself*: its web browser. So the page fetches
the patched payload from the backend and delivers it to
`POST http://127.0.0.1:9090` directly (the same protocol the well-known
exploit hosts use).

## Directory layout

```
pdr6/
├── Payload/                 # PS4 payload (freestanding C, rebuilt with gcc only)
│   ├── main.c               # jailbreak, config extraction, loopback bridge, BGFT install
│   ├── info.c               # local service on 127.0.0.1:9091 + /data/pdr6/ storage
│   ├── json.c               # minimal JSON parser (url/name/id/size/pkg_type)
│   ├── config.c             # PDR6CFG embedded-config blob (patched at runtime by the backend)
│   ├── mem.c                # freestanding libc-lite (memset/strlen/...)
│   ├── struct.h             # shared types & protocol constants
│   ├── lib/                 # entry point + syscall wrappers (GNU as syntax, no yasm needed)
│   └── ps4-libjbc/          # jailbreak (unchanged, from the original project)
└── Server/                  # Web interface + payload patcher (Node.js, no deps)
    ├── server.js            # HTTP server (static UI + /api/payload)
    ├── patcher.js           # embeds the JSON config into payload.bin
    ├── pkginfo.js           # auto-detects Content ID / title / PKG type from the pkg (HTTP Range)
    ├── sender.js            # legacy TCP sender (kept for reference; not used in the browser flow)
    └── public/index.html    # UI: PKG URL field + "Install" button
```

## Requirements

- A PS4 running **GoldHEN** with the **BinLoader (Payload) Server** enabled
  (default port `9090`, loopback-only).
- The web page is opened **from the PS4 browser** — this is what delivers the
  payload to `127.0.0.1:9090`.
- `gcc`, `make`, `python3`, `objcopy` to rebuild the payload (only if you modify it).
- `node` (any modern version) for the backend. No npm packages required.

## Build the payload

```sh
./Build.sh
```

This produces `Payload/payload.bin`. The compiled template is already committed,
so you normally don't need to rebuild.

## Run the web interface

```sh
cd Server
node server.js
# -> http://<this-machine-ip>:3000
```

Environment variables:

| Variable | Default | Purpose |
|---|---|---|
| `PDR6_PORT` | `3000` | HTTP port of the web interface |
| `PDR6_PAYLOAD` | `../Payload/payload.bin` | path to the payload template |

## Usage

1. Open the web page **in the PS4 browser** (`http://<this-machine-ip>:3000`).
2. Paste a **direct PKG URL** (the PS4 IP field no longer exists — the console
   receives the payload on its own `127.0.0.1`).
3. (Optional) click **Check BinLoader** to verify GoldHEN's server on
   `127.0.0.1:9090` answers `POST /status`.
4. Click **Install**. The backend patches the URL into `payload.bin`, the page
   receives the patched bytes and delivers them to `POST http://127.0.0.1:9090`.
5. The console shows a notification; the PKG download starts by itself.

You may optionally set the title, content ID, and package size. When omitted the
backend auto-detects everything it can:
- **size** — via an HTTP `HEAD` request (`Content-Length`);
- **content ID, title, package type** — by reading `PARAM.SFO` from the package
  header with a couple of HTTP `Range` requests (a few KB, never the whole file).
  The PKG type string is derived from the SFO `CATEGORY` the same way DPI does
  (`CATEGORY "gd"` → `PS4GD`, a patch `"gp"` → `PS4GP`, ...). If anything cannot
  be read (server without Range support, non-PKG URL, etc.) the backend silently
  falls back to the user-supplied/default values — the install flow is never
  blocked by auto-detection.

## On-console behaviour

- Storage (forced): `/data/pdr6/`
  - `/data/pdr6/config.json` — the JSON config written by the payload from the embedded data
- Loopback service: `127.0.0.1:9091`
  - `PDR6` command — install the package listed in `/data/pdr6/config.json`
  - `QUIT` command — stop the service
- BGFT task registration: `sceBgftServiceDownloadRegisterTask` /
  `sceBgftServiceIntDebugDownloadRegisterPkg` + `sceBgftServiceIntDownloadStartTask`

## Embedding protocol

The backend finds the byte sequence `50 44 52 36 43 46 47 01` (`PDR6CFG` + version
`0x01`) inside `payload.bin` and writes the JSON document after it (up to 4087
bytes). The payload reads the same region out of its own `.data` section at
runtime — no network round-trip needed.

## Notes / limitations

- The payload relies on the exact BGFT symbol names used by the original
  DirectPackageInstaller; if a future GoldHEN changes them, only `main.c` needs
  updating.
- `payload.bin` is the flattened binary expected by GoldHEN. It is produced with
  `objcopy --only-section .text/.data/.bss/.rodata`.
- For testing without a console, run the fake GoldHEN BinLoader HTTP server
  (`/tmp/opencode/fake_binloader_http.js` from the project history) on
  `127.0.0.1:9090`, then point the page's `POST /api/payload` → `127.0.0.1:9090`
  flow at it.
