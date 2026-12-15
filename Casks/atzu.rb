cask "atzu" do
  version "1.6.6"
  sha256 "b8e8a74c3c30d0137e590f73fed2e37939d2aaa065176b76d29a4879f0b7af72"

  url "https://downloads.atzuno.com/RefreshYourMac-#{version}.dmg"
  name "Atzuno Safe Data Cleaner"
  desc "Disk cleaner that rates what is safe to delete before removing anything"
  homepage "https://www.atzuno.com/safe-data-cleaner/"

  livecheck do
    url "https://downloads.atzuno.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Atzuno.app"

  zap trash: [
    "~/Library/Application Support/com.johnsheehy.RefreshYourMac",
    "~/Library/Application Support/RefreshYourMac",
    "~/Library/HTTPStorages/com.johnsheehy.RefreshYourMac",
    "~/Library/Preferences/com.johnsheehy.RefreshYourMac.plist",
    "~/Library/WebKit/com.johnsheehy.RefreshYourMac",
  ]
end
