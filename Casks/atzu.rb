cask "atzu" do
  version "1.6.11"
  sha256 "dd5dbafe3f8c26c60326563102a1087d9d71ba68d6a6c05d8287e40b610a8cd6"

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
