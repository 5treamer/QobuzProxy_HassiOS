# QobuzProxy

QobuzProxy shows up as a Qobuz Connect device in the Qobuz app and plays
through a DLNA renderer on your network (Sonos, Denon HEOS, upmpdcli, ...).

## Setup

1. Start the app and click **Open Web UI**. Turn on **Show in sidebar** to
   reach the web UI from the Home Assistant sidebar.
2. Log in to Qobuz. Inside Home Assistant the Qobuz login opens in a new tab
   on port 8689, because Qobuz refuses to load inside the Home Assistant page.
3. Click **+ Add Speaker**, pick your DLNA renderer and, if you like, a
   **Device type** (the icon the Qobuz app shows, e.g. Headphones).
4. Open the Qobuz app and pick the speaker from the device list.

Speakers and the Qobuz login are stored in the app's `/data` folder and
survive restarts and updates.

## Notes

- The app uses the host network, which the Qobuz app needs to find the
  speaker via mDNS. Port 8689 (web UI) and the ports from 8690 (speakers)
  and 7120 (audio proxy) must be free on the Home Assistant host.
- The local audio backend (sound card output) is not supported in this app.
- After you change a speaker's device type, the Qobuz app on iPad shows the
  new icon right away. On Android the new icon only appears after the device
  reconnects, and this is not yet consistent: turn Wi-Fi off and on again and
  restart the Qobuz app.
- The device types come from the reverse-engineered Qobuz Connect protocol in
  [StreamCore32](https://github.com/tobiasguyer/StreamCore32). The idea to make
  them configurable came from [qonductor](https://github.com/nickblt/qonductor).
  The names Streamer and Soundbar come from
  [qobuz-connect](https://github.com/ciaens/qobuz-connect), which read them
  from the Qobuz web player.
