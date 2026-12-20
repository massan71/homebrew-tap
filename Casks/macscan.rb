cask "macscan" do
  version "1.1.0"
  sha256 "314a8ba55e12cae6899dcead9175338147a4e7bf625ef4c5041c68ee866ed81d"

  url "https://github.com/massan71/MacScan/releases/download/v#{version}/MacScan-#{version}.zip"
  name "MacScan"
  desc "Malware scanner with heuristics, threat feeds and real-time monitoring"
  homepage "https://github.com/massan71/MacScan"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MacScan.app"
  binary "#{appdir}/MacScan.app/Contents/Resources/macscan"

  # The app is ad-hoc signed and not notarized: without this, Gatekeeper
  # refuses to open it after a download.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/MacScan.app"],
        must_succeed: false
  end

  # Stop the real-time monitor (installed with `macscan watch --install`) and the menu bar app
  uninstall launchctl: "com.macscan.watch",
            quit:      "local.macscan.app"

  # Quarantined files live in Application Support/macscan/Quarantine: zap moves them to the Trash.
  zap trash: [
    "~/.config/macscan",
    "~/Library/Application Support/macscan",
    "~/Library/Caches/macscan",
    "~/Library/LaunchAgents/com.macscan.watch.plist",
    "~/Library/Logs/macscan.log",
    "~/Library/Preferences/local.macscan.app.plist",
  ]
end
