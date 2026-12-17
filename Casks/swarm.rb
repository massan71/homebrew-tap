cask "swarm" do
  version "0.2.0"
  sha256 "b6be7dd13e3735d76d5aa3e17f3c5a55ce9a0bc56ca0833b2599f5758a4b98b1"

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
