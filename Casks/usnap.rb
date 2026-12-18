cask "usnap" do
  version "1.0.1"
  sha256 "be458291c6a36a9f6146c5d60066232f9fb04709949497e4a0877bde64e2e890"

  url "https://github.com/latentmode/usnap/releases/download/v#{version}/usnap-#{version}-arm64.dmg"
  name "usnap"
  desc "Ultra-lightweight native macOS screenshot and annotation app"
  homepage "https://ltnt.run/usnap/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "usnap.app"

  uninstall quit: "run.ltnt.usnap"

  zap trash: [
    "~/Library/Preferences/run.ltnt.usnap.plist",
  ]

  caveats <<~EOS
    usnap lives in your macOS menu bar (~984 KB app, 0% idle CPU, ~10 MB RAM).
    Signed with Developer ID and notarized by Apple.

    Shortcuts:
      ⌥⌘5  Capture area / square
      ⌥⌘6  Capture fullscreen
      ⌥⌘V  Open screenshot from clipboard
      ⌘C   Copy marked screenshot to clipboard
      ⌘S   Quick save
  EOS
end
