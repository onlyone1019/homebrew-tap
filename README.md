# Homebrew Tap for LumaRoute

Official Homebrew tap for [LumaRoute](https://github.com/onlyone1019/LumaRoute).

## Install

```bash
brew tap onlyone1019/tap
brew trust onlyone1019/tap # Required on Homebrew 7+
brew install --cask onlyone1019/tap/lumaroute
```

Because LumaRoute release builds are locally ad-hoc signed (not notarized by Apple), you can allow the app in **System Settings → Privacy & Security** on first launch, or install without the quarantine attribute:

```bash
brew install --cask --no-quarantine onlyone1019/tap/lumaroute
```

## Upgrade

```bash
brew upgrade --cask onlyone1019/tap/lumaroute
```

(LumaRoute also supports in-app Sparkle updates via **Check for Updates**.)
