cask "macscan" do
  version "1.1.2"
  sha256 "933a9b6347cdf199e9b260c5ea163e616db2d4af50e107537947d3916f21160b"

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
    # Turn the real-time monitor back on if it was on before an upgrade (uninstall stops it).
    run "{{appdir}}/MacScan.app/Contents/Resources/macscan",
        args:           ["watch", "--restore"],
        must_succeed:   false,
        writable_paths: ["~/Library/LaunchAgents", "~/.config/macscan", "~/Library/Logs"]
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
