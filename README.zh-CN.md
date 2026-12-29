# 我在哪

[English](README.md) | [简体中文](README.zh-CN.md)

iOS 6 离线卫星定位应用，无需联网即可获取当前经纬度与海拔。

## 功能

- CoreLocation 离线 GPS 定位，不依赖网络
- 显示纬度、经度、海拔
- 点「刷新」单次定位，取到位置后自动停止
- 黑底白字，适配 iPhone 4（3.5 英寸）与 iPhone 5（4 英寸）全屏
- 跟随设备系统语言：简体中文、繁體中文、English、日本語、한국어、Français、Deutsch、Español、Русский、Italiano、Português
- 使用 Theos 在 Linux 下编译，不需要 Xcode / macOS

## 免责声明

获取的数据与实际位置、海拔可能存在偏差，数值仅供参考。

## 安装

从 [Releases](https://github.com/Huangrant2020-Tech/Where-am-I/releases) 下载 `whereami.ipa`，用 AppSync 或 iOS 6 安装工具安装；也可以下载 `.deb` 通过 Cydia / `dpkg -i` 安装。

点「刷新」获取卫星定位，首次启动需允许定位权限。

## 编译

需要 Ubuntu + Theos、iPhoneOS9.3.sdk、clang-18 与真 ld64（cctools-port）：

```bash
bash build.sh
```

脚本会同步源码到 `~/projects/WhereAmI`，编译 armv7 / iOS 6 应用，生成 `whereami.ipa` 与 `.deb`。

## 信息

| 项目 | 值 |
| --- | --- |
| 显示名称 | 我在哪 / Where am I |
| Bundle ID | `huangrant2020.apps.whereami` |
| 可执行文件名 | `whereami` |
| 版本 | 1.0 |
| 最低系统 | iOS 6.0 |
| 架构 | armv7 |
| 作者 | Huangrant2020 |
