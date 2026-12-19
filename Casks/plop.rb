cask "plop" do
  version "0.1.18"
  sha256 "5b8af7f324b11365644e79dbaefb54af6da32e4330ca2533a766abbb88574322"

  url "https://apps.charlieholtz.com/plop/Plop-#{version}.dmg"
  name "Plop"
  desc "Menu bar screenshot tool with on-device naming and share links"
  homepage "https://plopshot.org/"

  livecheck do
    url "https://apps.charlieholtz.com/plop/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Plop.app"

  zap trash: [
    "~/Library/Application Support/Plop",
    "~/Library/Caches/org.plopshot.Plop",
    "~/Library/HTTPStorages/org.plopshot.Plop",
    "~/Library/Preferences/org.plopshot.Plop.plist",
  ]
end
