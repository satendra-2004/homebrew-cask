cask "clipy-recorder" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.1.104"
  sha256 arm:   "fb9ffcba273bbae231bdc84776fa95a8f808ef91ae45820116318d67319d0cdc",
         intel: "b23d1167400cf43169f23eafe02281b3e08ce32ecd2cc056085557d01fc223fb"

  url "https://cdn.clipy.online/desktop/stable/#{version}/Clipy_#{arch}.dmg"
  name "Clipy"
  desc "AI-native screen recorder"
  homepage "https://clipy.online/"

  livecheck do
    url "https://clipy.online/api/desktop/download?platform=darwin-aarch64&channel=stable"
    regex(%r{/v?(\d+(?:\.\d+)+)/Clipy[._-]}i)
    strategy :header_match
  end

  auto_updates true
  depends_on macos: :monterey

  app "Clipy.app"

  zap trash: [
    "~/Library/Application Support/online.clipy.desktop",
    "~/Library/Caches/online.clipy.desktop",
    "~/Library/HTTPStorages/online.clipy.desktop",
    "~/Library/Logs/online.clipy.desktop",
    "~/Library/Preferences/online.clipy.desktop.plist",
    "~/Library/Saved Application State/online.clipy.desktop.savedState",
    "~/Library/WebKit/online.clipy.desktop",
  ]
end
