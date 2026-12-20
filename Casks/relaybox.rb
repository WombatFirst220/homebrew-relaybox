cask "relaybox" do
  version "1.1.2"
  sha256 "aada44d620cb3cee0b63d9ef0101aebc648bb787932153b444953e801934831c"

  url "https://github.com/WombatFirst220/relaybox/releases/download/v#{version}/Relaybox-#{version}.zip"
  name "Relaybox"
  desc "Cockpit for AI terminals, project backlogs and Git state across machines"
  homepage "https://relaybox.elchkram.de/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Relaybox.app"
  binary "#{appdir}/Relaybox.app/Contents/MacOS/rb"

  zap trash: [
    "~/.config/relaybox",
    "~/Library/Preferences/dev.relaybox.mac.plist",
  ]
end
