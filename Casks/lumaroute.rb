cask "lumaroute" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.1,76"
  sha256 arm:   "81045d5609b9eb87b488e809c2f158b0c6eb9ba091b31af03df1126eb860efb7",
         intel: "4602a417235ad50ac54be2e186fa315ad96ca189f40885968718d1a42f97342e"

  url "https://github.com/onlyone1019/LumaRoute/releases/download/v#{version.csv.first}/LumaRoute-#{version.csv.first}-build.#{version.csv.second}-macos-#{arch}.dmg"
  name "LumaRoute"
  desc "Native macOS Mihomo proxy client"
  homepage "https://github.com/onlyone1019/LumaRoute"

  livecheck do
    url "https://github.com/onlyone1019/LumaRoute/releases/latest/download/appcast-arm64.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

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
