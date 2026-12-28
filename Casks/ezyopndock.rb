cask "ezyopndock" do
  version "1.0"
  sha256 "3f7a3154689c3bf605c10d6c97b0b999f3a409ec048cc6598c939150478e55ff"

  url "https://github.com/massan71/EzyOpnDock/releases/download/v#{version}/EzyOpnDock-#{version}.zip"
  name "EzyOpnDock"
  desc "Dock and menu bar app for EzyOpn, the home network manager for OPNsense"
  homepage "https://github.com/massan71/EzyOpnDock"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "EzyOpnDock.app"

  # The app is ad-hoc signed and not notarized: without this, Gatekeeper
  # refuses to open it after a download.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/EzyOpnDock.app"],
        must_succeed: false
  end

  # The app keeps running in the Dock / menu bar, so quit it before upgrading or removing it
  uninstall quit: "local.ezyopndock.app"

  # Sandboxed app: settings live in its container. The EzyOpn password is in the login
  # Keychain ("EzyOpnDock" item) and is not removed by zap.
  zap trash: [
    "~/Library/Application Scripts/local.ezyopndock.app",
    "~/Library/Containers/local.ezyopndock.app",
  ]
end
