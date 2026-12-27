cask "dotkeep" do
  version "1.0.1"
  sha256 "8f0a860f8ba56c7dc5716d49d41c2368a5307db5d927ef1b33bc54462ac214ed"

  url "https://github.com/davek-ai/dotkeep-releases/releases/download/v#{version}/DotKeep-#{version}.zip"
  name "DotKeep"
  desc "Menu bar app for managing dotfiles"
  homepage "https://github.com/davek-ai/dotkeep-releases"

  depends_on macos: :sequoia

  app "DotKeep.app"

  zap trash: [
    "~/Library/Application Support/DotKeep",
    "~/Library/Preferences/*dotkeep*.plist",
  ]
end
