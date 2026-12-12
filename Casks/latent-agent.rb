cask "latent-agent" do
  version "0.1.0"
  sha256 "c7bd774150882f543550065ef4182230b67eeb1ffc70314a03f06cbfb47e8b95"

  url "https://github.com/latentmode/apps/releases/download/v#{version}/LatentAgent-#{version}-arm64.dmg"
  name "Latent Agent"
  desc "Work with coding agents and review Git changes"
  homepage "https://github.com/latentmode/apps#latent-agent"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Latent Agent.app"

  zap trash: [
    "~/Library/Preferences/dev.latentmode.agent.plist",
    "~/Library/WebKit/dev.latentmode.agent",
  ]
end
