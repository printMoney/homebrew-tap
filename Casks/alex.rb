# frozen_string_literal: true

cask "alex" do
  version "1.0.0"
  sha256 "c5d7036d082d03545632a470dbf84e235a5245723394ea7168cc368c4b7b43b5"

  url "https://github.com/printMoney/alex/releases/download/v#{version}/Alex-#{version}-arm64.zip"
  name "Alex"
  desc "Privacy-focused local AI chat app for Apple Silicon Macs powered by Ollama"
  homepage "https://github.com/printMoney/alex"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Alex.app"

  uninstall quit: "org.alexlocal.Alex"

  zap trash: [
    "~/Library/Caches/org.alexlocal.Alex",
    "~/Library/HTTPStorages/org.alexlocal.Alex",
    "~/Library/Preferences/org.alexlocal.Alex.plist",
  ]

  caveats <<~CAVEATS
    Alex isn't notarized by Apple. The first time you open it, macOS may block it:
    open System Settings > Privacy & Security, scroll to Security and click Open Anyway.

    Alex connects locally to Ollama (http://127.0.0.1:11434). If you don't have Ollama yet:
      brew install ollama && ollama pull gemma4
  CAVEATS
end
