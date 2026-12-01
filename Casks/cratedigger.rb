cask "cratedigger" do
  version "1.0.0"
  sha256 "b290eca14c2a53f4dc34e51c5e587401ca26a8fa9d12a24c4ccc420d561528e3"

  url "https://github.com/printMoney/cratedigger/releases/download/v#{version}/Cratedigger.zip"
  name "Cratedigger"
  desc "Music and video downloader built on yt-dlp"
  homepage "https://github.com/printMoney/cratedigger"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Cratedigger.app"

  uninstall quit: "io.github.printmoney.cratedigger"

  zap trash: [
    "~/Library/Application Support/Cratedigger",
    "~/Library/Caches/io.github.printmoney.cratedigger",
    "~/Library/HTTPStorages/io.github.printmoney.cratedigger",
    "~/Library/HTTPStorages/io.github.printmoney.cratedigger.binarycookies",
    "~/Library/Logs/Cratedigger",
    "~/Library/Preferences/io.github.printmoney.cratedigger.plist",
  ]

  caveats <<~CAVEATS
    Cratedigger isn't notarized by Apple. The first time you open it, macOS blocks it:
    open System Settings > Privacy & Security, scroll to Security and click Open Anyway.
  CAVEATS
end
