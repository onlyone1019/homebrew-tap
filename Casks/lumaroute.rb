cask "lumaroute" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.34,64"
  sha256 arm:   "aa8c0d8d2066f7bffbe942511f197357df6ddac810d0b77abefce72594be1dcb",
         intel: "d91065d3f43c28035fccb0d6eabac3c539ce10682a320ff25e3ee365edc8d881"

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
    If macOS blocks the first launch, allow it in:
      System Settings -> Privacy & Security
    Or install without quarantine:
      brew install --cask --no-quarantine onlyone1019/tap/lumaroute
  EOS
end
