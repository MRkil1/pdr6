'use strict';

const net = require('net');

// GoldHEN / Mira payload server ports (same list used by the original project)
const PAYLOAD_PORTS = [9090, 9021, 9020];

function tryConnect(ip, port, timeoutMs) {
  return new Promise((resolve, reject) => {
    const sock = new net.Socket();
    sock.setNoDelay(true);
    let settled = false;

    const timer = setTimeout(() => {
      if (!settled) {
        settled = true;
        sock.destroy();
        reject(new Error(`connection to ${ip}:${port} timed out`));
      }
    }, timeoutMs);

    sock.on('connect', () => {
      if (!settled) {
        settled = true;
        clearTimeout(timer);
        resolve(sock);
      }
    });

    sock.on('error', (err) => {
      if (!settled) {
        settled = true;
        clearTimeout(timer);
        sock.destroy();
        reject(err);
      }
    });

    sock.connect({ host: ip, port });
  });
}

function writeAll(sock, buffer) {
  return new Promise((resolve, reject) => {
    sock.on('error', reject);
    sock.write(buffer, (err) => {
      if (err) return reject(err);
      // Half-close: the payload server executes the payload once the stream
      // is complete (FIN received).
      sock.end(() => resolve());
    });
  });
}

/**
 * Send a payload.bin to the GoldHEN payload server on the console.
 * Tries 9090, then 9021, then 9020.
 */
async function sendPayload(ip, payloadBuffer) {
  let lastErr = null;

  for (const port of PAYLOAD_PORTS) {
    let sock = null;
    try {
      sock = await tryConnect(ip, port, 3000);
      await writeAll(sock, payloadBuffer);

      // Give the payload server time to read the stream and launch the binary
      // before the socket is torn down.
      await new Promise((r) => setTimeout(r, 500));
      sock.destroy();
      return { ok: true, port };
    } catch (err) {
      lastErr = err;
      if (sock) {
        try { sock.destroy(); } catch { /* ignore */ }
      }
    }
  }

  throw new Error(
    `cannot reach the GoldHEN payload server on ${ip} ` +
    `(ports ${PAYLOAD_PORTS.join(', ')}): ${lastErr ? lastErr.message : 'unknown error'}`
  );
}

/**
 * Lightweight connectivity probe — returns which payload port answered.
 */
async function probePorts(ip, timeoutMs = 3000) {
  const reachable = [];
  for (const port of PAYLOAD_PORTS) {
    try {
      const sock = await tryConnect(ip, port, timeoutMs);
      reachable.push(port);
      sock.destroy();
    } catch { /* not reachable */ }
  }
  return reachable;
}

module.exports = { sendPayload, probePorts, PAYLOAD_PORTS };
