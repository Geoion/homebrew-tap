cask "gestalt" do
  version "0.1.0"
  sha256 "3228865ae670eccaeeb608c36aa543bfcc0746062d13abafb1c5a47ec7856c6b"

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
