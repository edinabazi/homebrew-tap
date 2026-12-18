cask "playhead" do
  arch arm: "arm64", intel: "x64"

  version "1.0.1"
  sha256 arm:   "e95487b651e2e87e8e74069e225668f55949b12b04b346838690db41af4ef460",
         intel: "c513e385df7be25230dc867d24d244e99da3408a2e1796ef22e43134207e9137"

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
