cask "stablyai-orca" do
  arch arm: "arm64", intel: "x64"

  version "1.4.284"
  sha256 arm:   "ecf5bde6a0bf45feae9d907bfc4d3dfb90859bc138cc9c15069d6fa430f3bbeb",
         intel: "9b584bb6b93bea3b5dbd5449b77534a3f9e704d9ad7c8c2e765393678357c0ae"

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
