#!/usr/bin/env bash
# pdr6 — build the self-contained PS4 payload
#
# Requirements: gcc, python3, objcopy (binutils), make, node (for the server)
set -e

cd "$(dirname "$0")"

echo "[1/3] Building payload syscall/entry lib..."
make -C Payload/lib

echo "[2/3] Building payload.bin..."
make -C Payload

echo "[3/3] Verifying embedded config marker..."
MARKER=$(python3 - <<'PY'
data = open("Payload/payload.bin", "rb").read()
idx = data.find(b"PDR6CFG")
if idx == -1:
    raise SystemExit("ERROR: PDR6CFG marker not found in payload.bin")
print("OK (marker at 0x%04x, %d bytes of config space)" % (idx, 0x1000 - 8 - 1))
PY
)
echo "$MARKER"

echo
echo "Done. You can now run:"
echo "  cd Server && node server.js"
