cask "playhead" do
  arch arm: "arm64", intel: "x64"

  version "1.0.3"
  sha256 arm:   "d5f544b0b8ea9d4ba9d124d5392a1e998a66967c656619f7d2a7a18754101782",
         intel: "010d4be8ea1e5b004ac04c1f37daacac53b0dad9298cd5f92981ee4d8d00d04a"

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
