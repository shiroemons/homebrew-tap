cask "sobani" do
  version "202612.3"
  sha256 "e65c210aa4b0477185a13af89285f968617eafddcaab7390ad0b0f92ada45b3f"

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
