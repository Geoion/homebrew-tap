cask "gestalt" do
  version "0.2.2"
  sha256 "471b7e7ef4fdbf14b3d853438a460a80617f7a65d28b0524108bb3115f3526ea"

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
