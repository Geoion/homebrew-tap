cask "gestalt" do
  version "0.2.0"
  sha256 "4fdfe09190c4fb72b9cd6a0ba9ac1fd639b2106331901c0042c7e66ca18a3393"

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
