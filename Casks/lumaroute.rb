cask "lumaroute" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.40,70"
  sha256 arm:   "e9886e29cb49aedbb711691389b9d37de55aa179e9f18db16dd9874a5602d1dc",
         intel: "373acb215085fc1e3dc3fe6ea76b276b259104001e7dc4463c0d3b96aeb1dab2"

  url "https://github.com/onlyone1019/LumaRoute/releases/download/v#{version.csv.first}/LumaRoute-#{version.csv.first}-build.#{version.csv.second}-macos-#{arch}.dmg"
  name "LumaRoute"
  desc "Native macOS Mihomo proxy client"
  homepage "https://github.com/onlyone1019/LumaRoute"

  livecheck do
    url "https://github.com/onlyone1019/LumaRoute/releases/latest/download/appcast-arm64.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "LumaRoute.app"

  zap trash: [
    "~/Library/Application Support/LumaRoute",
    "~/Library/Caches/app.lumaroute.desktop",
    "~/Library/Preferences/app.lumaroute.desktop.plist",
  ]

  caveats <<~EOS
    LumaRoute is locally ad-hoc signed and not notarized by Apple.
    If macOS blocks the first launch, verify the source and allow it in:
      System Settings -> Privacy & Security
  EOS
end
