cask "loscaricone" do
  version "1.0.0"
  sha256 "87ecaae9af9cb2b52863f7457d34bb880f75ddd23a7684000e6e2d4c9bf950d1"

  url "https://github.com/massan71/LoScaricone/releases/download/v#{version}/LoScaricone-#{version}.zip"
  name "Lo Scaricone"
  desc "Downloader for public MEGA file and folder links"
  homepage "https://github.com/massan71/LoScaricone"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Lo Scaricone.app"

  # The app is ad-hoc signed and not notarized: without this, Gatekeeper
  # refuses to open it after a download.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Lo Scaricone.app"],
        must_succeed: false
  end

  uninstall quit: "net.sangalli.LoScaricone"

  zap trash: [
    "~/Library/Application Support/Lo Scaricone",
    "~/Library/HTTPStorages/net.sangalli.LoScaricone",
    "~/Library/Preferences/net.sangalli.LoScaricone.plist",
  ]
end
