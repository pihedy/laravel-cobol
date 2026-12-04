FROM debian:bookworm-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      gnucobol gcc libc6-dev lighttpd ca-certificates curl \
 && rm -rf /var/lib/apt/lists/*

ENV COB_LIBRARY_PATH=/app/build \
    LARAVEL_COBOL_CONTAINER=1

WORKDIR /app
EXPOSE 8000

CMD ["sh", "/app/docker/entrypoint.sh"]
