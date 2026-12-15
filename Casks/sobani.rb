cask "sobani" do
  version "202612.0"
  sha256 "25ba6456b958a9402d7e58750605a604c55dccdf2a50889764143ae38c8b6317"

  url "https://github.com/shiroemons/sobani/releases/download/v#{version}/Sobani-universal.dmg"
  name "Sobani"
  desc "Desktop acrylic stand app that displays character images"
  homepage "https://github.com/shiroemons/sobani"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Sobani.app"

  zap trash: [
    "~/Library/Application Support/Sobani",
    "~/Library/Preferences/com.shiroemons.Sobani.plist",
  ]
end
