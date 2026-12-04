#!/bin/sh
set -e
cd /app

if [ ! -f .env ]; then
    cp .env.example .env
fi
if ! grep -q '^APP_KEY=..*' .env; then
    bash ./cobtisan key:generate
fi

bash ./cobtisan build
bash ./cobtisan migrate --seed

echo ""
echo "  INFO  Server running on [http://localhost:8000]."
echo "        Or at the next scheduled batch window, whichever comes first."
echo ""
exec lighttpd -D -f /app/docker/lighttpd.conf
