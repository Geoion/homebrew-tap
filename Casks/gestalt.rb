cask "gestalt" do
  version "0.2.1"
  sha256 "db1a55fc256652b548eebe248985c3c072160762f18de4925a8b134bd5b06365"

  url "https://gestalt.404cloud.win/Gestalt-#{version}.dmg"
  name "Gestalt"
  desc "Native window switcher and sidebar for macOS"
  homepage "https://gestalt.404cloud.win/"

  livecheck do
    url "https://gestalt.404cloud.win/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Gestalt.app"

  zap trash: [
    "~/Library/Application Support/com.eskiyin.gestalt",
    "~/Library/Caches/com.eskiyin.gestalt",
    "~/Library/Preferences/com.eskiyin.gestalt.contexts.plist",
    "~/Library/Preferences/com.eskiyin.gestalt.plist",
  ]
end
