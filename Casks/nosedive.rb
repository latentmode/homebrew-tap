cask "nosedive" do
  version "0.7.0"
  sha256 "8e1c0f927edc58ddd59e922ddd102573e77a3dcb1d650951feaa7c2dea17c4a1"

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
    Nosedive requires macOS 26.4 or later. On first launch it downloads about 2 GB of models.
  EOS
end
