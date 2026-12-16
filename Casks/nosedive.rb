cask "nosedive" do
  version "0.8.0"
  sha256 "c4cf8de619cbc0b65d041d827db3f3755d4aadc993aa46c65195de49cbd6e159"

  url "https://github.com/latentmode/nosedive/releases/download/v#{version}/Nosedive-#{version}.zip"
  name "Nosedive"
  desc "Control what's on your screen by talking or typing, using local models"
  homepage "https://github.com/latentmode/nosedive"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Nosedive.app"

  uninstall quit: "run.ltnt.cuedive"

  zap trash: [
    "~/Library/Application Support/Nosedive",
    "~/Library/Preferences/run.ltnt.cuedive.plist",
  ]

  caveats <<~EOS
    Nosedive requires macOS 26.4 or later. On first launch it downloads about 3.5 GB of models.
  EOS
end
