cask "plop" do
  version "0.1.13"
  sha256 "a4ce839bfb1832e91bb8dc61e4a65976a6635bc749e3a705ded09593f6f30493"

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
