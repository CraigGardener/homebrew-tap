cask "ingetrazo" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.4.2"
  sha256 arm:   "04e1d3adb563b8461543e861ad3e3010ce1ff34a295ce4f79b84b96e75086636",
         intel: "9126b7981bfc65fc2b9032b242d3071900f752a9bb19e0e7ec0abdb168587eb0"

  url "https://github.com/ingelibre/ingetrazo/releases/download/v#{version}/IngeTrazo-#{version}-macos-#{arch}.dmg"
  name "IngeTrazo"
  desc "3D modeler for architecture, engineering and design"
  homepage "https://ingetrazo.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "IngeTrazo.app"

  zap trash: [
    "~/.local/share/ingetrazo",
    "~/Library/Application Support/IngeTrazo",
    "~/Library/Caches/IngeTrazo",
    "~/Library/Containers/com.ingetrazo.IngeTrazo.Thumbnail",
    "~/Library/Logs/IngeTrazo",
    "~/Library/Preferences/com.ingetrazo.IngeTrazo.plist",
    "~/Library/Saved Application State/com.ingetrazo.IngeTrazo.savedState",
  ]
end
