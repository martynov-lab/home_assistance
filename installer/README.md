# Local build and delivery to Telegram

Builds the Android release APK on this machine and sends it to a Telegram bot.
The script is written in Dart: `dart` ships with the Flutter SDK, nothing else
needs installing. Run the commands from the repository root.

| Script | What it does |
| --- | --- |
| `build_release_android.dart` | Android APK → Telegram bot |
| `release_utils.dart` | shared helpers: version, running processes, sending to the bot |

## One-time setup

Copy `installer/telegram.env.example` to `installer/telegram.env` and fill in
`TELEGRAM_BOT_TOKEN` and `TELEGRAM_CHAT_ID`. The `telegram.env` file is in
`.gitignore` — the token never reaches the repository.

## Android

```bash
dart run installer/build_release_android.dart            # build the APK and send it to the bot
dart run installer/build_release_android.dart --no-send  # only build into build/release/
```

`flutter build apk --release --split-per-abi`; the bot receives the `arm64-v8a`
split with a "version + file name + commit" caption. The version comes from
`pubspec.yaml`: bump it before a release.

The APK is signed with the **debug key** — fine for installing on your own
device, not for Google Play.
