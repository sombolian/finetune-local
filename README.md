<p align="center">
  <img src="assets/icon.png" width="148" alt="FineTune Local app icon">
</p>

<h1 align="center">FineTune Local for macOS</h1>

<p align="center">
  <strong>Adjust the volume of each Mac app from your menu bar.</strong>
</p>

<p align="center">
  A free, open-source macOS volume mixer with per-app volume, mute, and audio routing.
</p>

<p align="center">
  <a href="https://github.com/sombolian/finetune-local/releases/latest/download/FineTune-Local.zip"><img src="https://img.shields.io/badge/Download_for_macOS-0A84FF?style=for-the-badge&amp;logo=apple&amp;logoColor=white" alt="Download FineTune Local for macOS"></a>
</p>

<p align="center">
  <a href="https://github.com/sombolian/finetune-local/releases/latest"><img src="https://img.shields.io/github/v/release/sombolian/finetune-local?label=release&amp;color=1677CF" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/macOS-15.4%2B-30343B" alt="macOS 15.4 or later">
  <img src="https://img.shields.io/badge/Apple_Silicon-native-30343B" alt="Native Apple silicon">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPLv3-30343B" alt="GPLv3 license"></a>
</p>

<p align="center">
  <img src="assets/finetune-local-mixer.png" width="570" alt="FineTune Local macOS volume mixer with individual volume sliders, mute buttons, and green audio meters for Discord, Google Chrome, and Roblox Studio">
</p>

---

FineTune Local is a volume mixer for Mac, similar to EarTrumpet on Windows. Turn down a browser while you keep a call audible, mute a game without changing the Mac’s volume, or send one app to headphones and another to speakers. Click the icon in the macOS menu bar to get to every control.

## Features

- **Per-app volume and mute.** Set each app’s volume independently. Unmute restores the app’s previous level.
- **Recently playing apps.** The mixer shows apps playing audio and keeps them available for 90 seconds after playback stops. Pin apps you want to keep in the list.
- **One row per app.** Windows and identifiable audio helpers share the parent app’s name, icon, volume, and mute setting. Multiple Roblox Studio windows share one row, and Discord renderer audio appears under Discord.
- **Live output meters.** A green meter fills from the bottom beside each app. It reflects the app’s output after its volume and mute controls.
- **Audio routing, EQ, and shortcuts.** Send apps to different audio devices, use the 10-band equalizer and AutoEQ, and bind shortcuts for volume or mute.

## Install

The downloadable build requires **macOS 15.4 or later** and an **Apple silicon Mac**.

1. Quit any mixer that is already controlling per-app audio.
2. [Download FineTune-Local.zip](https://github.com/sombolian/finetune-local/releases/latest/download/FineTune-Local.zip), unzip it, and move **FineTune Local.app** to **Applications**.
3. Open the app and allow **System Audio Recording** when macOS asks. Click the FineTune Local icon in your menu bar. Apps appear when they play audio.

The release is ad hoc signed and has no Apple notarization ticket. If macOS blocks the first launch, check the SHA-256 file attached to the release and see Apple’s instructions for opening a trusted download. [Apple Support](https://support.apple.com/en-us/102445)

## Build from source

Use Xcode to build the `FineTune` scheme. The build guide includes the exact commands to produce and sign a local `.app`. [Build guide](LOCAL-BUILD.md)

For automation and advanced audio setup, see the [URL schemes](guide/url-schemes.md), [AutoEQ guide](guide/autoeq.md), and [troubleshooting guide](guide/troubleshooting.md). If you report an audio issue, include your macOS version, output device, and the app that was playing. [Report an issue](https://github.com/sombolian/finetune-local/issues/new)

## Credits and license

FineTune Local is an independent fork of [FineTune](https://github.com/ronitsingh10/FineTune) by Ronit Singh and contributors. It preserves the upstream source history and is distributed under the [GNU GPL v3](LICENSE).
