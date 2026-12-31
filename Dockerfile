# renovate: datasource=custom.runtime-refresh depName=runtime-refresh
ARG RUNTIME_REFRESH=2026-12-28

FROM node:18-alpine AS runtime
ARG RUNTIME_REFRESH
RUN apk upgrade --no-cache
WORKDIR /app

FROM runtime AS dev

RUN \
    apk add --no-cache bash

FROM runtime AS prod

COPY . /app

CMD ["node", "/app/dist/server.js"]
