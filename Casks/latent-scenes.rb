cask "latent-scenes" do
  version "0.1.0"
  sha256 "91be6733bdd47e92cb0d64afc1d0fdc7340ab76d9e654bded6673f3b7cc9abd5"

  url "https://github.com/latentmode/apps/releases/download/v#{version}/LatentScenes-#{version}-arm64.dmg"
  name "Latent Scenes"
  desc "Write stories, create characters and review manuscript revisions"
  homepage "https://github.com/latentmode/apps#latent-scenes"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Latent Scenes.app"

  zap trash: [
    "~/Library/Preferences/dev.latentmode.scenes.plist",
    "~/Library/WebKit/dev.latentmode.scenes",
  ]
end
