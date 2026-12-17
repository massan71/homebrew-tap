cask "swarm" do
  version "0.1.0"
  sha256 "1d8dfb9c829f1fbc1167ed330aef072136c608b44e45075ebc47d73cbac9fe9e"

  url "https://github.com/massan71/swarm/releases/download/v#{version}/Swarm-#{version}.zip"
  name "Swarm"
  desc "Torrent client with libtorrent built in, multi-source search and VPN kill switch"
  homepage "https://github.com/massan71/swarm"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Swarm.app"

  # The app is ad-hoc signed and not notarized: without this, Gatekeeper
  # refuses to open it after a download.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Swarm.app"],
        must_succeed: false
  end

  uninstall quit: "app.swarm.Swarm"

  zap trash: [
    "~/Library/Application Support/Swarm",
    "~/Library/Caches/app.swarm.Swarm",
    "~/Library/Preferences/app.swarm.Swarm.plist",
    "~/Library/Saved Application State/app.swarm.Swarm.savedState",
  ]
end
