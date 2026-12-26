#!/usr/bin/env bash
# Kept for convenience. The real downloader is download_images.sh.
exec "$(cd "$(dirname "$0")/.." && pwd)/download_images.sh" "$@"
