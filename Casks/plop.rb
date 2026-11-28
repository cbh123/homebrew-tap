cask "plop" do
  version "0.1.8"
  sha256 "25166bf4b556ddff9f51a0a4d60fcd6e7e22bbe12fe8687d0b40669b634289b0"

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
