cask "sobani" do
  version "202612.1"
  sha256 "c0d4c881b9d2443af5442497d8313e4132d9efd709a43a8e57ded8a6707ab908"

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
