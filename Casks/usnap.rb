cask "usnap" do
  version "1.0.3"
  sha256 "6c68ab21c8cc67fd80c7e65b38030158568d3a40d70a7a7839de7f52a19c4e69"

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
    usnap lives in your macOS menu bar (~968 KB app, 0% idle CPU, ~10 MB RAM).
    Signed with Developer ID and notarized by Apple.

    Shortcuts:
      ⌥⌘5  Capture area / square
      ⌥⌘6  Capture fullscreen
      ⌥⌘V  Open screenshot from clipboard
      ⌘C   Copy marked screenshot to clipboard
      ⌘S   Quick save
  EOS
end
