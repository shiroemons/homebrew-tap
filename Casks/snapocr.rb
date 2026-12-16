cask "snapocr" do
  version "1.2.0"
  sha256 "852191553c17b56182ee3d89b9264704192c76c785c931c6b77ccf423b5af5f3"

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
