cask "bettercap-mac" do
  version "1.0.1"
  sha256 "8bad02b7c45f9441e9d7c361b6b7f5a064cd12e681286850ec70d06aae895ad9"

  url "https://github.com/massan71/bettercap-mac/releases/download/v#{version}/Bettercap-#{version}.zip"
  name "Bettercap per macOS"
  desc "Native interface for the bettercap network attack and monitoring framework"
  homepage "https://github.com/massan71/bettercap-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "bettercap"
  depends_on macos: :sonoma

  app "Bettercap.app"

  # The app is ad-hoc signed and not notarized: without this, Gatekeeper
  # refuses to open it after a download.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Bettercap.app"],
        must_succeed: false
  end

  uninstall quit: "net.sangalli.BettercapMac"

  zap trash: [
    "~/Library/Application Support/BettercapMac",
    "~/Library/Preferences/net.sangalli.BettercapMac.plist",
  ]

  caveats <<~EOS
    Use bettercap only on networks you own or are explicitly authorized to test.

    The app finds the bettercap formula in #{HOMEBREW_PREFIX}/bin/bettercap and
    starts it as root through the macOS administrator password prompt.
  EOS
end
