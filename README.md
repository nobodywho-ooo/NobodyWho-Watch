![NobodyWho](./nobodywho-apple-watch.png)

[![Discord](https://img.shields.io/discord/1308812521456799765?logo=discord&style=flat-square)](https://discord.gg/qhaMc2qCYB)
[![Matrix](https://img.shields.io/badge/Matrix-000?logo=matrix&logoColor=fff)](https://matrix.to/#/#nobodywho:matrix.org)
[![Mastodon](https://img.shields.io/badge/Mastodon-6364FF?logo=mastodon&logoColor=fff&style=flat-square)](https://mastodon.gamedev.place/@nobodywho)
[![Docs](https://img.shields.io/badge/Docs-lightblue?style=flat-square)](https://docs.nobodywho.ooo)

# NobodyWho Apple Watch app

The world's first Apple Watch app that can run AI locally, powered by **[NobodyWho](https://github.com/nobodywho-ooo/nobodywho)**, a library designed to run LLMs locally and efficiently on any device.

[![App Store Badge](./app-store-badge.png)](https://apps.apple.com/us/app/nobodywho-wrist/id6762020355?platform=watch)

Even if this Apple Watch app works without any iOS companion app, but Apple still requires an empty iOS app in the Xcode project, since a standalone watchOS app is submitted in the App Store Connect like an iOS app.

**Note**: Currently, you can run the project on a physical watch, but the release build is broken. This is because NobodyWho's swift bindings don't support arm64_32 (old Apple Watch). A release build without arm64_32 support works, but the binaries gets rejected by Apple.