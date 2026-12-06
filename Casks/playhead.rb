cask "playhead" do
  arch arm: "arm64", intel: "x64"

  version "0.4.1"
  sha256 arm:   "3ae55cbc4483db9da8b6eaeb95789c056c4d6d83ee751a6e24136ed60ee884dd",
         intel: "f7927b82a7cec7e275fb0ef0fb12792d5ba6020c444d6febe7463a5d7eddb0cc"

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
