# nginx base pinned by digest, plus Alpine security fixes released after the upstream image
# was built. Rebuild to pick up new fixes: docker compose build --no-cache nginx (docs/operazioni.md).
FROM nginx:1.31-alpine@sha256:25a0ee122bb000ec1286aa01f6dd34c8e01fb1a2c730e723398c513093cdc2c8
RUN apk upgrade --no-cache
