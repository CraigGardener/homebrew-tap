cask "stablyai-orca" do
  arch arm: "arm64", intel: "x64"

  version "1.4.281"
  sha256 arm:   "9db5e4fd6520db40f7e8e20e16d9bdadda6acf069086a54caba54cc2175a9ec8",
         intel: "39c0196b4ebae7951557f12eb59b756c7b131402207e47fc6e6886cdd27f9846"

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
