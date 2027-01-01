cask "loscaricone" do
  version "1.1.0"
  sha256 "d6f6386816715d9fc7edabb6b3e29efa85400959942ec30d66010272c767b013"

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
