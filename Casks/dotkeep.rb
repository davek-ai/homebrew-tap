cask "dotkeep" do
  version "1.0.0"
  sha256 "0ad8784c5b094d8324d244fd49946ba4a824f50da20b728a48f5c6302cb30716"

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
