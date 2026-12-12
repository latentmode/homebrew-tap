cask "latent-chat" do
  version "0.1.0"
  sha256 "a52b241ecc11d4604d6cec9b6cb31c783e78fe660eeb7ff66b04fd7bea357476"

  url "https://github.com/latentmode/apps/releases/download/v#{version}/LatentChat-#{version}-arm64.dmg"
  name "Latent Chat"
  desc "Chat with local and hosted models, attach files and branch conversations"
  homepage "https://github.com/latentmode/apps#latent-chat"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Latent Chat.app"

  zap trash: [
    "~/Library/Preferences/dev.latentmode.chat.plist",
    "~/Library/WebKit/dev.latentmode.chat",
  ]
end
