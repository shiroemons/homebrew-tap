cask "sobani" do
  version "202612.2"
  sha256 "ff73aa6081188db68c74feb6a28b038dd63978946161e7cc292d2890740c8315"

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
