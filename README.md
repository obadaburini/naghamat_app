# Naghamat

A Flutter ringtone soundboard with seven phone/app-themed buttons. Tapping a row plays its bundled MP3 through a shared audioplayers AudioPlayer.

## Screenshot

The actual running web interface has one main screen; additional screenshots would repeat the same controls.

![Seven ringtone buttons](docs/screenshots/ringtone-list.png)

## Implementation

Flutter, Dart, Material widgets, and audioplayers. lib/main.dart defines the seven full-width rows and the shared player. assets/music-1.mp3 through assets/music-7.mp3 provide local audio. The UI uses a purple app bar and colored icons on white rows.

There are no accounts, streamed tracks, playlists, recordings, background-playback controls, or persistent preferences. The app has no visible playback progress indicator.

## Run

Use Flutter with Dart 3.10.8 or a compatible SDK:

```sh
flutter pub get
flutter run -d chrome
flutter build web --release --no-web-resources-cdn
```

No credentials are needed. The release web build passed with Flutter 3.38.9 and the interface was opened locally. A ringtone control was clicked, but audible playback and device audio behavior require a manual check. Native platform builds were not validated.
