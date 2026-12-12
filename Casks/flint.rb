cask "flint" do
  version "0.6.8"
  sha256 "a97fb4ec5c60c859aa8403b46f7a0de95fce3eda48318f959ba01877db11ffc3"

  url "https://github.com/latentmode/flint/releases/download/v#{version}/Flint-#{version}-arm64.dmg"
  name "Flint"
  desc "Metal 4 inference engine and menu bar app for Qwen4 on Apple Silicon"
  homepage "https://github.com/latentmode/flint"

  depends_on arch: :arm64
  depends_on :macos

  app "Flint.app"
  binary "#{appdir}/Flint.app/Contents/Resources/bin/flint"

  zap trash: [
    "~/.flint",
    "~/Library/Preferences/dev.latentmode.flint.plist",
  ]

  caveats <<~EOS
    Flint requires an Apple Silicon M3, M4, M5, or M6 Mac running macOS 26.4+.
    Signed with Developer ID and notarized by Apple.

    Quick start:
      1. Open Flint from Applications (lives in your macOS menu bar)
      2. Download Qwen4-35B-A3B-Q4X-min in the UI or via: flint download latentmode/Qwen4-35B-A3B-Q4X-min
      3. Wire up OpenCode & Pi in 1 click from the UI or via: flint setup all
  EOS
end
