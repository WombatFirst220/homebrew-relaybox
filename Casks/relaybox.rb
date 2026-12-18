cask "relaybox" do
  version "1.1.0"
  sha256 "9c1acc8bf60c9392dc6aabb2dc49f02815091e61e1f07735c051af87b4e63755"

  url "https://github.com/WombatFirst220/relaybox/releases/download/v#{version}/Relaybox-#{version}.zip"
  name "Relaybox"
  desc "Cockpit for AI terminals, project backlogs and Git state across machines"
  homepage "https://relaybox.elchkram.de/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "Relaybox.app"
  binary "#{appdir}/Relaybox.app/Contents/MacOS/rb"

  zap trash: [
    "~/.config/relaybox",
    "~/Library/Preferences/dev.relaybox.mac.plist",
  ]
end
