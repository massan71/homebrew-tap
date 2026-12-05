cask "bettercap-mac" do
  version "1.1.0"
  sha256 "760f6c1e8f37aa09fdba76c41e9e072198f8b172116587437c959af799fe9777"

  url "https://github.com/massan71/bettercap-mac/releases/download/v#{version}/Bettercap-#{version}.zip"
  name "Bettercap per macOS"
  desc "Native interface for the bettercap network attack and monitoring framework"
  homepage "https://github.com/massan71/bettercap-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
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

  uninstall launchctl: "net.sangalli.BettercapMac.helper",
            quit:      "net.sangalli.BettercapMac",
            delete:    [
              "/Library/Application Support/BettercapMac",
              "/Library/LaunchDaemons/net.sangalli.BettercapMac.helper.plist",
              "/Library/PrivilegedHelperTools/net.sangalli.BettercapMac.helper",
            ]

  zap trash: [
    "/var/log/net.sangalli.BettercapMac.helper.log",
    "~/Library/Application Support/BettercapMac",
    "~/Library/Caches/net.sangalli.BettercapMac",
    "~/Library/HTTPStorages/net.sangalli.BettercapMac",
    "~/Library/Preferences/net.sangalli.BettercapMac.plist",
  ]

  caveats <<~EOS
    Use bettercap only on networks you own or are explicitly authorized to test.

    The app finds the bettercap formula in #{HOMEBREW_PREFIX}/bin/bettercap and
    starts it as root through the macOS administrator password prompt. To be asked
    only once, install the privileged helper from Settings > Helper.

    Known issue in bettercap 2.42.0: modules such as syn.scan and arp.spoof can fail
    with "No Such Device" on macOS. The app works around it for net.sniff.
  EOS
end
