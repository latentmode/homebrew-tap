cask "flint" do
  version "0.6.2"
  sha256 "21cb2803c7eb377c3a642620576095c734e232c16e19ee12d312aac7a15b9f02"

  url "https://github.com/latentmode/flint/releases/download/v#{version}/Flint-#{version}-arm64.dmg"
  name "Flint"
  desc "Apple Silicon (M3-M6) Metal 4 inference engine and menu bar app for Qwen4-35B-A3B"
  homepage "https://github.com/latentmode/flint"

  depends_on arch: :arm64

  app "Flint.app"
  binary "#{appdir}/Flint.app/Contents/Resources/bin/flint"

  zap trash: [
    "~/Library/Preferences/dev.latentmode.flint.plist",
    "~/.flint",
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
