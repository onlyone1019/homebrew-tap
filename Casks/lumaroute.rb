cask "lumaroute" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.2,77"
  sha256 arm:   "fb9abb82f7600034d8eb90e41188c7d9285a660408e68e60ca3c358980ace40b",
         intel: "85df4654fd659916c90e1f4123d682dbdb9cf406edb1de6bcaf3d07454130452"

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
