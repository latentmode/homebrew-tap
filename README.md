# LatentMode Homebrew Tap

Official Homebrew tap for **[Flint](https://github.com/latentmode/flint)** — an Apple Silicon (M3–M6) Metal 4 inference engine and native macOS menu bar app for Qwen4-35B-A3B.

## Install

```bash
brew install --cask --no-quarantine latentmode/tap/flint
```

This installs both:
- **`/Applications/Flint.app`** — Native macOS status bar app (start/stop server, fast `hf-xet` model downloads, 1-click OpenCode & Pi setup)
- **`flint`** CLI on your `PATH` (`flint serve`, `flint download`, `flint setup all`, `flint opencode`, `flint pi`)
