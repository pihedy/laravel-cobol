# The COBOL app baked into the image, like the Laravel one:
# no bind mount, compiled and seeded at build time.
FROM debian:bookworm-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      gnucobol gcc libc6-dev lighttpd \
 && rm -rf /var/lib/apt/lists/*

ENV COB_LIBRARY_PATH=/app/build \
    LARAVEL_COBOL_CONTAINER=1

COPY . /app
WORKDIR /app

RUN rm -rf build database/data/*.dat* database/data/migrations.log .env \
 && cp .env.example .env \
 && bash ./cobtisan key:generate \
 && bash ./cobtisan build \
 && bash ./cobtisan migrate --seed

CMD ["lighttpd", "-D", "-f", "/app/docker/lighttpd.conf"]
