cask "plop" do
  version "0.1.17"
  sha256 "be9fda2070faf2dad94de81683097a798489199181a583ca0fcd46d84aaffd9e"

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
