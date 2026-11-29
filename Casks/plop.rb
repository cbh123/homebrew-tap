cask "plop" do
  version "0.1.14"
  sha256 "48de294ab315a9fc81bd88f4c04ef6bd0120f70f2f931ed87deee3ad00086ec7"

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
