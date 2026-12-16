cask "nosedive" do
  version "0.8.1"
  sha256 "c8cd4b7e011ab3f57c3b62f2004436d94b85679d633a4abe70efbbd3014ec3e1"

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
