# keenranger/homebrew-tap

Personal Homebrew tap for HealthDrop tooling.

## Install

```bash
brew install --cask keenranger/tap/healthdrop-helper
healthdrop install   # start the background mirror agent
```

## Casks

- `healthdrop-helper` — signed, notarized macOS agent that mirrors the
  [HealthDrop](https://keenranger.github.io/healthdrop/) iCloud export to
  `~/.healthdrop/` so sandboxed consumers (AI agents, scripts) can read it
  without TCC prompts. Apple Silicon, macOS 14+.

The `.dmg` release assets are hosted on this repository because the app
source repository is private; each `healthdrop-helper-v*` release here
carries the notarized binary for the matching app version.
