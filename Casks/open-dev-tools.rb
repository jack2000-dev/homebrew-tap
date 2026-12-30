cask "open-dev-tools" do
  arch arm: "arm64"

  version "1.0.0"
  sha256 "560fdac7b7b9edc6d0a42a73dec4a4fa8e989cb2a628ac1319098c6b0eb2004a"

  url "https://github.com/jack2000-dev/open-dev-tools/releases/download/v#{version}/OpenDevTools-#{version}-#{arch}.dmg"
  name "Open Dev Tools"
  desc "Fast, offline-first native macOS developer utilities powered by Blood"
  homepage "https://github.com/jack2000-dev/open-dev-tools"

  depends_on macos: ">= :sequoia"

  app "OpenDevTools.app"
  binary "#{appdir}/OpenDevTools.app/Contents/MacOS/odt"

  zap trash: [
    "~/Library/Preferences/dev.opendevtools.app.plist",
    "~/Library/Saved Application State/dev.opendevtools.app.savedState",
  ]

  caveats <<~EOS
    If macOS Gatekeeper blocks the unsigned open-source build on first launch, run:
      xattr -dr com.apple.quarantine /Applications/OpenDevTools.app
  EOS
end
