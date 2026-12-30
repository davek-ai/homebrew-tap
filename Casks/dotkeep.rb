cask "dotkeep" do
  version "1.0.3"
  sha256 "f83ac2d9103b222e1794b8c563a0a9f3c7af0d10e8e7325d47441268081c5a17"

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
