# Self-contained build: the application source is part of this app folder
# (ha-addon/app), so Home Assistant needs nothing but this repository and
# PyPI for the pinned dependencies.
# The base image is fixed here on purpose: Home Assistant may pass its own
# Alpine base image (without Python) as BUILD_FROM.
FROM python:3.11-slim

COPY app /app

# Dependencies are pinned to exact versions with hashes (exported from
# uv.lock); the app itself is installed without pulling anything else.
RUN pip install --no-cache-dir --require-hashes -r /app/requirements.txt \
    && pip install --no-cache-dir --no-deps --no-build-isolation /app

# Home Assistant mounts the app's persistent storage at /data:
# config.yaml (speakers) and the Qobuz credential cache live there.
ENV QOBUZPROXY_DATA_DIR=/data

COPY run.sh /run.sh
RUN chmod a+x /run.sh

CMD ["/run.sh"]
