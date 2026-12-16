cask "ration" do
  version "0.1.0,20261216221652"
  sha256 "af1ece5d9395c69f0ca3ef508438e02f674b6b2f43fcd5b58f29babd98b2b4bd"

  url "https://gabrieljeffrey.com/ration/releases/Ration-#{version.csv.first}-#{version.csv.second}.zip"
  name "Ration"
  desc "Menu bar app that protects a limited internet connection"
  homepage "https://gabrieljeffrey.com/ration/"

  livecheck do
    url "https://gabrieljeffrey.com/ration/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :golden_gate"

  app "Ration.app"

  uninstall quit: "com.gabrieljeffrey.ration"

  zap trash: [
    "~/Library/Application Support/Ration",
    "~/Library/Caches/com.gabrieljeffrey.ration",
    "~/Library/HTTPStorages/com.gabrieljeffrey.ration",
    "~/Library/Preferences/com.gabrieljeffrey.ration.plist",
  ]

  caveats <<~EOS
    Ration's network filter is a system extension. To remove it, open Ration's
    Settings and choose "Remove the extension" under Slow and Block before uninstalling, or
    remove it afterwards in System Settings > General > Login Items & Extensions.
  EOS
end
