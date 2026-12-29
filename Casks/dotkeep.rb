cask "dotkeep" do
  version "1.0.2"
  sha256 "6b4447c17592ca0fff3b942d5084274d3fa135c96f322f26b9c4d939a13991f8"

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
