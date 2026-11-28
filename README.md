# NMusic — Nexora Music

NMusic is a rebranded integration foundation built from the supplied YTPro Android project and NexorConverter audio conversion engine.

## Included in this source
- Existing YTPro WebView-based YouTube browsing/streaming implementation retained.
- Native converter screen integrated into the same Android application.
- MP3 (LAME JNI), M4A/AAC and WAV conversion paths from NexorConverter.
- Converter output folder: `Download/NMusic/Musik`.
- Application ID: `com.nexora.nmusic`.
- Release build workflow: `.github/workflows/build.yml`.

## Build
GitHub Actions runs `setup_lame.sh`, installs Android SDK 34 / CMake 3.22.1, then builds `assembleRelease` with Java 17 and Gradle 8.7.

## Important implementation notes
This is an initial source integration, not a claim that every planned feature is complete. The original YTPro playback implementation remains WebView-based. The converter is available from the `⇄ Convert` button. Advanced native media-library playback, full download-resolution selection (including 4K/8K), actual decoder FPS/codec/bitrate overlay, equalizer, and full media-session controls remain future integration work. Resolution choices must reflect formats actually offered by the source and device decoder capability.

Respect the original project licenses and third-party service terms. Do not bypass YouTube access controls or service restrictions.
