cask "playhead" do
  arch arm: "arm64", intel: "x64"

  version "1.0.4"
  sha256 arm:   "1b441f7c72f0a850ee71d400f65440e655145f8667d56512094c46507b385856",
         intel: "d62c043eb78ec36b915f113a9a64d61516045d9b3c7e1e8688aaa292171003fb"

  url "https://github.com/edinabazi/playhead/releases/download/v#{version}/Playhead-mac-#{arch}.dmg"
  name "Playhead"
  desc "Local-first music player with waveform playback"
  homepage "https://playheadapp.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Playhead.app"

  zap trash: [
    "~/Library/Application Support/Playhead",
    "~/Library/Caches/com.playhead.app",
    "~/Library/Caches/com.playhead.app.ShipIt",
    "~/Library/Caches/playhead-updater",
    "~/Library/HTTPStorages/com.playhead.app",
    "~/Library/Preferences/com.playhead.app.plist",
    "~/Library/Saved Application State/com.playhead.app.savedState",
  ]
end
