cask "lumaroute" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.35,65"
  sha256 arm:   "788eb6889f37a4a37b41d94e39f597c356e25a01b7d8469e9e5eec07a416aa23",
         intel: "8d48074ecc721d748503e40fc103b6e5aab08ba710ceb77950f3f39f98b7741b"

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
