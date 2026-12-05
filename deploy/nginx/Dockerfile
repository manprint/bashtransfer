# nginx base pinned by digest, plus Alpine security fixes released after the upstream image
# was built. Rebuild to pick up new fixes: docker compose build --no-cache nginx (docs/operazioni.md).
FROM nginx:1.31-alpine@sha256:7fc0fb4af7bf006aeb31aea88069976060f8f0a0a86b667126742cc17f4e31ae
RUN apk upgrade --no-cache
