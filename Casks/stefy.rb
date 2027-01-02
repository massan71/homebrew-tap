cask "stefy" do
  version "1.0.0"
  sha256 "f41de114dd0d6e20cf773cc3d3074f1c03077fdc3faeebde4ca64183d180142b"

  url "https://github.com/massan71/Stefy/releases/download/v#{version}/Stefy-#{version}.zip"
  name "Stefy"
  desc "Recover appointments from the Errands iPhone app and export them"
  homepage "https://github.com/massan71/Stefy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Stefy.app"

  # The app is ad-hoc signed and not notarized: without this, Gatekeeper
  # refuses to open it after a download.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Stefy.app"],
        must_succeed: false
  end

  uninstall quit: "net.sangalli.stefy"

  # Copies of the iPhone data in ~/Documents/Stefy are the user's and are kept.
  zap trash: [
    "~/Library/Preferences/net.sangalli.stefy.plist",
    "~/Library/Saved Application State/net.sangalli.stefy.savedState",
  ]
end
