cask "sobani" do
  version "202612.5"
  sha256 "ccfc44ebc34e312598fa0b5c2a8285a0408d8f08c7d4fed283a54ccc5e753c20"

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
