cask "open-dev-tools" do
  arch arm: "arm64"

  version "1.2.0"
  sha256 "5befd0c4b0323227a2c49189b4434fa48fdfc367faa21e165b38d6b481f0b689"

  url "https://github.com/jack2000-dev/open-dev-tools/releases/download/v#{version}/OpenDevTools-#{version}-#{arch}.dmg"
  name "Open Dev Tools"
  desc "Fast, offline-first native macOS developer utilities powered by Blood"
  homepage "https://github.com/jack2000-dev/open-dev-tools"

  depends_on macos: :sequoia

  app "OpenDevTools.app"
  binary "#{appdir}/OpenDevTools.app/Contents/MacOS/odt"

  zap trash: [
    "~/Library/Preferences/dev.opendevtools.app.plist",
    "~/Library/Saved Application State/dev.opendevtools.app.savedState",
  ]

  caveats <<~EOS
    Open Dev Tools is an unsigned open-source build (no paid Apple Developer ID).
    If macOS Gatekeeper blocks it on first launch:
      1. Open System Settings -> Privacy & Security -> Security -> click "Open Anyway"
      2. Or run: xattr -dr com.apple.quarantine /Applications/OpenDevTools.app
  EOS
end
