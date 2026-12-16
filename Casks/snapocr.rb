cask "snapocr" do
  version "1.3.0"
  sha256 "e66f008a2e8a73aef6260131049f4c93b5c78cc7534e535a38abb765736a1629"

  url "https://github.com/shiroemons/snapocr/releases/download/v#{version}/SnapOCR.dmg"
  name "SnapOCR"
  desc "OCR screen text via global hotkey and copy to clipboard"
  homepage "https://github.com/shiroemons/snapocr"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "SnapOCR.app"

  zap trash: [
    "~/Library/Application Scripts/com.shiroemons.snapocr",
    "~/Library/Caches/com.shiroemons.snapocr",
    "~/Library/Containers/com.shiroemons.snapocr",
    "~/Library/HTTPStorages/com.shiroemons.snapocr",
    "~/Library/Preferences/com.shiroemons.snapocr.plist",
  ]
end
