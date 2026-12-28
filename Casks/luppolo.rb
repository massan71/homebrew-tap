cask "luppolo" do
  version "1.0.1"
  sha256 "27f286b1839f3431583fccbb2b50f699a3b9faf7995794ad6e0e9212180b49f7"

  url "https://github.com/massan71/luppolo/releases/download/v#{version}/Luppolo.zip"
  name "Luppolo"
  desc "Graphical Homebrew manager with a menu bar item"
  homepage "https://github.com/massan71/luppolo"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Luppolo.app"

  # The app is ad-hoc signed and not notarized: without this, Gatekeeper
  # refuses to open it after a download.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Luppolo.app"],
        must_succeed: false
  end

  # No `uninstall quit:` on purpose: Luppolo runs brew itself, so quitting it while it
  # upgrades its own cask would cut that brew process off halfway.

  zap trash: [
    "~/Library/Caches/net.luppolo.app",
    "~/Library/HTTPStorages/net.luppolo.app",
    "~/Library/Preferences/net.luppolo.app.plist",
  ]
end
