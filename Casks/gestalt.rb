cask "gestalt" do
  version "0.1.1"
  sha256 "03e5063ea6d44d383076af8c0d45167c0c35e7681a92c0a28fa9b7bd4c3ed380"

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
