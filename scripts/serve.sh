#!/usr/bin/env bash
# Serves the deck at http://localhost:8000. Use PORT=9000 to change the port.
set -euo pipefail

export PORT="${PORT:-8000}"

cd "$(dirname "$0")/.."

# "python3 -m http.server" does a reverse DNS lookup before it accepts
# connections, which can hang for 30+ seconds on macOS. This skips the lookup
# and only listens on this computer.
exec python3 -c '
import http.server, os, socketserver, sys

class Server(socketserver.ThreadingTCPServer):
    allow_reuse_address = True
    daemon_threads = True

port = int(os.environ["PORT"])
try:
    server = Server(("127.0.0.1", port), http.server.SimpleHTTPRequestHandler)
except OSError as error:
    sys.exit(f"Could not use port {port}: {error.strerror}. Try: PORT={port + 1} ./scripts/serve.sh")

print(f"Deck: http://localhost:{port}", flush=True)
print("Press Ctrl+C to stop.", flush=True)
try:
    server.serve_forever()
except KeyboardInterrupt:
    print()
'
