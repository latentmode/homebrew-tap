cask "usnap" do
  version "1.0.0"
  sha256 "a8993606ff04c1f1bfa87deda533c5e4ec96a61675e5f9c3d38742d7bde7c8b7"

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
    usnap lives in your macOS menu bar (~896 KB app, 0% idle CPU, ~10 MB RAM).
    Signed with Developer ID and notarized by Apple.

    Shortcuts:
      ⌥⌘5  Capture area / square
      ⌥⌘6  Capture fullscreen
      ⌥⌘V  Open screenshot from clipboard
      ⌘C   Copy marked screenshot to clipboard
      ⌘S   Quick save
  EOS
end
