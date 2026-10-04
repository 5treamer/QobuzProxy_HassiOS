#!/bin/sh
set -e

# Options set in the Home Assistant UI are written to /data/options.json.
if [ -f /data/options.json ]; then
    QOBUZPROXY_LOG_LEVEL="$(python3 -c 'import json; print(json.load(open("/data/options.json")).get("log_level", "info"))')"
    export QOBUZPROXY_LOG_LEVEL
fi

exec qobuz-proxy
