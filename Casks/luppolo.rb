cask "luppolo" do
  version "1.0.0"
  sha256 "9d4b61acab730c9aa23c6b87eba834b41d5d8d6d40e183aee114926be7532e38"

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
