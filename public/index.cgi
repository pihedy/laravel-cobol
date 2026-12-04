#!/bin/sh
# The bootstrap. Its only job is to find /app and step aside.
cd /app || exit 1
export COB_LIBRARY_PATH=/app/build
exec /app/build/index
