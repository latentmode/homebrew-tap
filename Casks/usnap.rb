cask "usnap" do
  version "1.0.0"
  sha256 "041534351a2c4546d9f0260566c15bbbecfc6623281797a2a4b5c97d0a47c6dd"

  url "https://github.com/latentmode/usnap/releases/download/v#{version}/usnap-#{version}-arm64.zip"
  name "usnap"
  desc "Ultra-lightweight native macOS screenshot and annotation app"
  homepage "https://ltnt.run/usnap/"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "usnap.app"

  uninstall quit: "run.ltnt.usnap"

  zap trash: [
    "~/Library/Preferences/run.ltnt.usnap.plist",
  ]

  caveats <<~EOS
    usnap lives in your macOS menu bar (~892 KB app, 0% idle CPU, ~10 MB RAM).
    Signed with Developer ID Application certificate and hardened runtime.

    Shortcuts:
      ⌥⌘5  Capture area / square
      ⌥⌘6  Capture fullscreen
      ⌥⌘V  Open screenshot from clipboard
      ⌘C   Copy marked screenshot to clipboard
      ⌘S   Quick save
  EOS
end
