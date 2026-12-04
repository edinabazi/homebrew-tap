cask "playhead" do
  arch arm: "arm64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "adedb678b6ae0d5c8dfd928ad98a404bc26359e751921cf53b18de462a76d430",
         intel: "1a8f8cd07ea1882aa6b008af167b31cebae25f9c15f6c38c7fddc28286499a19"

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
