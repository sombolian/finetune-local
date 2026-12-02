# FineTune Local 1.9.5

An independent local build of FineTune by Ronit Singh and contributors, based on upstream commit 2285279 (v1.9.0 plus appcast). Licensed under GPLv3. See LICENSE and the original project at https://github.com/ronitsingh10/FineTune.

Modified December 2, 2026. The mixer shows apps that produce an audio signal and keeps their controls visible for 90 seconds after the last signal. Activity detection works before mute and volume adjustments. Pinned apps stay visible. The menu shows each application’s volume setting and a green meter for its current audio output. The build groups running windows and nested audio helpers by application bundle. Tap membership is updated when audio clients change. Other changes cover restoring volume on unmute, detecting signal on all channels, and retiring the old callback safely during an output switch. The helper grouping and input peak fixes were informed by upstream PR #479. The crossfade failure was reported in upstream issue #461.

The local build uses a separate bundle identifier, settings folder and URL scheme. Automatic updates from the upstream project are disabled.

## Build

Run from the source directory with Xcode installed.

```sh
xcodebuild -project FineTune.xcodeproj -scheme FineTune -configuration Release \
  -destination 'platform=macOS,arch=arm64' -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO build
ditto build/Build/Products/Release/FineTune.app 'FineTune Local.app'
codesign --force --deep --sign - 'FineTune Local.app'
codesign --force --sign - --entitlements FineTune/FineTune.entitlements 'FineTune Local.app'
```

Quit other volume mixers before opening FineTune Local. Grant System Audio Recording access for per-app audio controls. This local package targets Apple silicon and macOS 15.4 or later.
