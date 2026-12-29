# Where am I

[English](README.md) | [简体中文](README.zh-CN.md)

Get latitude, longitude and altitude from GPS satellites without an internet connection on iOS 6.

## Features

- Offline GPS fix via CoreLocation, no network required
- Latitude, longitude and altitude
- One-tap **Refresh**: single fix, stops updating automatically
- Black background, white text; full screen on both iPhone 4 (3.5") and iPhone 5 (4")
- Follows device language: English, 简体中文, 繁體中文, 日本語, 한국어, Français, Deutsch, Español, Русский, Italiano, Português
- Built with Theos on Linux, no Xcode or macOS required

## Disclaimer

GPS readings may differ from the actual location and altitude. All values are for reference only.

## Install

Download `whereami.ipa` from [Releases](https://github.com/Huangrant2020-Tech/Where-am-I/releases) and install it with AppSync or an iOS 6 installer. Alternatively install the `.deb` package with Cydia / `dpkg -i`.

Tap **Refresh** to get a satellite fix. Allow location access on first launch.

## Build

Requires Ubuntu with Theos, iPhoneOS9.3.sdk, clang-18 and real ld64 (cctools-port):

```bash
bash build.sh
```

`build.sh` syncs the sources to `~/projects/WhereAmI`, builds the armv7 iOS 6 app, and outputs `whereami.ipa` and the `.deb` package.

## Info

| Item | Value |
| --- | --- |
| Display name | 我在哪 / Where am I |
| Bundle ID | `huangrant2020.apps.whereami` |
| Executable | `whereami` |
| Version | 1.0 |
| Minimum OS | iOS 6.0 |
| Architecture | armv7 |
| Author | Huangrant2020 |
