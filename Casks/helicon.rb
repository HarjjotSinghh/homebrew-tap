cask "helicon" do
  version "0.23.7"
  sha256 "79aaf9198ef792d49b74398c7073e31f9b9468cca006f6912ee9278ec5d61cee"

  url "https://github.com/HarjjotSinghh/helicon/releases/download/v#{version}/Helicon_#{version}_universal.dmg"
  name "Helicon"
  desc "Desktop app for Meta's Muse Code CLI"
  homepage "https://helicon.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Helicon.app"

  zap trash: [
    "~/Library/Application Support/app.helicon.desktop",
    "~/Library/Caches/app.helicon.desktop",
    "~/Library/Preferences/app.helicon.desktop.plist",
    "~/Library/Saved Application State/app.helicon.desktop.savedState",
    "~/Library/WebKit/app.helicon.desktop",
  ]

  caveats <<~EOS
    Helicon is not Apple-notarized yet. On first launch, macOS 15 and later
    need System Settings > Privacy & Security > Open Anyway, or run:
      xattr -dr com.apple.quarantine "#{appdir}/Helicon.app"
  EOS
end
