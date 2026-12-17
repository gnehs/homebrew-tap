# gnehs Homebrew Tap

Homebrew Casks for macOS desktop applications maintained by [gnehs](https://github.com/gnehs).

## Install

```sh
brew install --cask gnehs/tap/bearwarden
brew install --cask gnehs/tap/subtitle-translator-electron
brew install --cask gnehs/tap/qwenasr-studio
brew install --cask gnehs/tap/moss-transcribe-studio
brew install --cask gnehs/tap/unsquish
```

BearWarden requires macOS Tahoe (26) or later and supports Apple Silicon and Intel Macs. QwenASR Studio and MOSS Transcribe Studio require macOS Sonoma or later, an Apple Silicon (`arm64`) Mac, and install `ffmpeg` as a dependency. Subtitle Translator requires macOS Monterey or later. Unsquish requires macOS Tahoe (26) or later and an Apple Silicon (`arm64`) Mac, and installs `ffmpeg` as a dependency.

## Upgrade

```sh
brew update
brew upgrade
```

To upgrade one cask:

```sh
brew upgrade --cask bearwarden
brew upgrade --cask subtitle-translator-electron
brew upgrade --cask qwenasr-studio
brew upgrade --cask moss-transcribe-studio
brew upgrade --cask unsquish
```

## Uninstall

```sh
brew uninstall --cask bearwarden
brew uninstall --cask subtitle-translator-electron
brew uninstall --cask qwenasr-studio
brew uninstall --cask moss-transcribe-studio
brew uninstall --cask unsquish
```

The QwenASR Studio, MOSS Transcribe Studio and Unsquish uninstalls do not remove the shared `ffmpeg` formula automatically. Remove it separately only if no other application needs it:

```sh
brew uninstall ffmpeg
```

## Limitations and security notice

- BearWarden requires macOS Tahoe (26) or later and supports Apple Silicon and Intel Macs.
- BearWarden is experimental password-management software and has not undergone an independent cryptographic review or security audit. Keep a tested backup of your vault and do not use BearWarden as the only copy of important credentials or data.
- QwenASR Studio and MOSS Transcribe Studio are Apple Silicon-only and require macOS Sonoma or later.
- QwenASR Studio and MOSS Transcribe Studio install the `ffmpeg` formula automatically through Homebrew.
- Unsquish is Apple Silicon-only and requires macOS Tahoe (26) or later. It runs fastest on an M5 or later, whose neural accelerators it uses; M1 to M4 run a slower path. It installs the `ffmpeg` formula automatically and downloads its model on first run.
- The applications are distributed from their upstream GitHub Release DMG files. This tap pins each download to a SHA256 checksum for the listed release.
- All five Casks remove only `com.apple.quarantine` after installation or upgrade. The upstream applications are not currently notarized by Apple; this tap does not claim that they are signed or notarized.
- Removing quarantine does not guarantee launch: macOS security checks may still require user approval or prevent launch. Review the upstream source and release before installing.
- This tap does not provide support for upstream application bugs, model files, or third-party service configuration.
