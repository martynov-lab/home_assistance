# Home Assistance

Flutter app for the home meteo station: CO₂, temperature, humidity, pressure
and battery, live and as charts, plus an Android home screen widget.

## Screens

- **Now** — CO₂ gauge colored by the station thresholds, tiles with sparklines
  for the last hour, battery. Polls `/state` every 10 seconds while the app is
  open; pull down to refresh.
- **History** — the last hour or 24 hours of any metric with min, average and
  max. History lives in the station memory and resets on reboot.
- **Settings** — station address, device info, indicator LED,
  auto-calibration, CO₂ thresholds, CO₂ calibration, reboot, app theme.

## Connecting

The app talks to `http://<address>/api/v1` (see `docs/openapi.yaml`). The
default address is `meteo.local`; if the phone does not resolve mDNS names,
enter the station IP in Settings. The phone must be on the same Wi-Fi.

## Home screen widget (Android)

Long-press the home screen → Widgets → Home Assistance. The widget shows CO₂
with its band, temperature, humidity, pressure and the update time. It
refreshes every 15 minutes in the background (the WorkManager minimum), when
the app receives new readings, and on the refresh button. Tapping it opens the
app.

## Release

See [installer/README.md](installer/README.md): one command builds the release
APK and sends it to a Telegram bot.
