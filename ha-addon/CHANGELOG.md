# Changelog

## 1.7.6-ha5

- Self-contained: the application source is part of the app folder, and the
  dependencies are pinned with hashes. Home Assistant only needs this
  repository (and PyPI) to build the app.

## 1.7.6-ha4

Sums up everything the Home Assistant app adds to
[QobuzProxy](https://github.com/leolobato/qobuz-proxy) 1.7.6 so far.

### Home Assistant app

- Installs from this repository and builds on your Home Assistant device
  (amd64 and aarch64).
- Uses the host network, so the Qobuz app finds the speakers via mDNS.
- Web UI inside Home Assistant (ingress), with a **Show in sidebar** switch.
  The Qobuz login opens in a new tab on port 8689.
- Speakers and the Qobuz login are stored in the app's `/data` folder and
  survive restarts and updates.
- `log_level` option (debug, info, warning, error).

### Device type per speaker

- Choose the icon the Qobuz app shows for each speaker: Speaker, Streamer,
  Soundbar, Headphones, TV, Laptop, Phone, Tablet or Google Cast.
- Pick it in the web UI, in `config.yaml` (`device_type`) or with
  `QOBUZPROXY_DEVICE_TYPE`.
- The type is sent on all three ways the Qobuz app learns about a device:
  the mDNS announcement, the display info request and the Qobuz Connect
  session.
- Streamer and Soundbar may show a similar icon in the Qobuz app, but they
  are different types.
- On iPad the Qobuz app shows a changed icon right away. On Android it only
  appears after the device reconnects, and this is not yet consistent: turn
  Wi-Fi off and on again and restart the Qobuz app.

### Sources

- Device type values: [StreamCore32](https://github.com/tobiasguyer/StreamCore32)
  by Tobias Guyer.
- Idea to make the device type configurable:
  [qonductor](https://github.com/nickblt/qonductor) by nickblt.
- Names Streamer and Soundbar:
  [qobuz-connect](https://github.com/ciaens/qobuz-connect) by ciaens.
