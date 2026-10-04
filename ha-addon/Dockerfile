# Home Assistant builds this with only the ha-addon/ folder as context,
# so the application source is downloaded from GitHub.
# The base image is fixed here on purpose: Home Assistant may pass its own
# Alpine base image (without Python) as BUILD_FROM and ignore build.yaml.
FROM python:3.11-slim

ARG QOBUZ_PROXY_REF=main
# BUILD_VERSION (set by Home Assistant) is echoed so that every app version
# re-downloads the source instead of reusing a cached layer.
ARG BUILD_VERSION=dev
RUN echo "Building QobuzProxy app ${BUILD_VERSION} from ${QOBUZ_PROXY_REF}" \
    && pip install --no-cache-dir \
    "qobuz-proxy @ https://github.com/5treamer/qobuz-proxy/archive/${QOBUZ_PROXY_REF}.tar.gz"

# Home Assistant mounts the app's persistent storage at /data:
# config.yaml (speakers) and the Qobuz credential cache live there.
ENV QOBUZPROXY_DATA_DIR=/data

COPY run.sh /run.sh
RUN chmod a+x /run.sh

CMD ["/run.sh"]
