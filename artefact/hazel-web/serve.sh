#!/usr/bin/env bash
# Serve the prebuilt Hazel web IDE with type slicing. Needs only Python 3.
# Must be HTTP, not file://: Hazel's evaluator runs in a Web Worker.
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
port="${1:-8000}"
if [ ! -f "$here/www/index.html" ]; then
  echo "error: $here/www is missing; extract the full hazel-web bundle first" >&2
  exit 1
fi
if ! command -v python3 >/dev/null; then
  echo "error: python3 not found; it is all this script needs" >&2
  exit 1
fi
echo "Serving Hazel at http://localhost:${port}/  (Ctrl-C to stop)"
exec python3 -m http.server "$port" --directory "$here/www"
