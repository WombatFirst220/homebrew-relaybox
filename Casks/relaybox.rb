cask "relaybox" do
  version "1.1.1"
  sha256 "e59c5c50590ac90fa59ed94c472fbfee99e3a9e229eb17649adaf43c1cea5b3e"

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
