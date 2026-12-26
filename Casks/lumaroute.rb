cask "lumaroute" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.0,75"
  sha256 arm:   "b8a10d24d5d16e9283b5ea639e4e4be5d784e22b045eaeb818419f4efefe0ddb",
         intel: "21bb121c6f261c629c70e4a158c43186b81866089ddf4127e4630a93053ec5b7"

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
