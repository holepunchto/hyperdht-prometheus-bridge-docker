FROM node:24.24.0-bookworm@sha256:2eff7bfe375e165896a9398f15ec98647a1882909c9fb31fca16dd3e1dfe3624

RUN useradd --create-home -u 4820 hyperdht-prometheus-bridge

# Should not be changed (target loc of a volume)
ENV DHT_PROM_PROMETHEUS_TARGETS_LOC=/home/hyperdht-prometheus-bridge/prometheus/targets.json

COPY package.json package-lock.json /home/hyperdht-prometheus-bridge/

WORKDIR /home/hyperdht-prometheus-bridge

RUN npm ci --omit=dev

RUN mkdir /home/hyperdht-prometheus-bridge/prometheus

USER hyperdht-prometheus-bridge

ENTRYPOINT ["./node_modules/.bin/bare", "./node_modules/.bin/hyperdht-prometheus-bridge-bare"]
