cask "atzu" do
  version "1.6.7"
  sha256 "af3316ac85b61537de1b417cd336256d9bb5f6d8d44c474a4bcbc03ff2448222"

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
