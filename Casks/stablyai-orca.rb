cask "stablyai-orca" do
  arch arm: "arm64", intel: "x64"

  version "1.4.287"
  sha256 arm:   "928392d1a1b30e46bf116d240ee4fa1e0312988c7b3657fa3bdabdc8a77fccaa",
         intel: "90663c3465e7e7015877fc1b5ff8d0f544da7f9c56eb6e09da0eb47789fdd996"

  url "https://github.com/stablyai/orca/releases/download/v#{version}/orca-macos-#{arch}.dmg"
  name "Orca"
  desc "Run a fleet of coding agents with your own subscriptions"
  homepage "https://orca.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Orca.app"
  binary "#{appdir}/Orca.app/Contents/Resources/bin/orca"

  zap trash: [
    "~/Library/Application Support/Orca",
    "~/Library/Caches/com.stablyai.orca",
    "~/Library/Caches/com.stablyai.orca.ShipIt",
    "~/Library/Logs/Orca",
    "~/Library/Preferences/com.stablyai.orca.plist",
    "~/Library/Saved Application State/com.stablyai.orca.savedState",
  ]
end
