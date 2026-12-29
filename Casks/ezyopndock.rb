cask "ezyopndock" do
  version "1.1"
  sha256 "8da8ec49e9970b9917e649b3a632c91259aaae0189435cb41e35bad8e9aa29d1"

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
