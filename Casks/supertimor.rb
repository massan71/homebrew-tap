cask "supertimor" do
  version "1.3.1"
  sha256 "5f3ca4ed40f6481f1af2fb1acb54cf47322a5cc863230216f1dbc2a7d9e50c6f"

  url "https://github.com/massan71/SuperTimor/releases/download/v#{version}/SuperTimor-#{version}.zip"
  name "SuperTimor"
  desc "Malware scanner with heuristics, threat feeds and real-time monitoring"
  homepage "https://github.com/massan71/SuperTimor"

  livecheck do
    url :url
    strategy :github_latest
  end

  # YARA runs the built-in rules for macOS stealers plus Apple's and Elastic's.
  depends_on formula: "yara"
  depends_on macos: :sonoma

  app "SuperTimor.app"
  binary "#{appdir}/SuperTimor.app/Contents/Resources/supertimor"

  # The app is ad-hoc signed and not notarized: without this, Gatekeeper
  # refuses to open it after a download.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/SuperTimor.app"],
        must_succeed: false
    # Turn the real-time monitor back on if it was on before an upgrade (uninstall stops it).
    run "{{appdir}}/SuperTimor.app/Contents/Resources/supertimor",
        args:           ["watch", "--restore"],
        must_succeed:   false,
        writable_paths: ["~/Library/LaunchAgents", "~/.config", "~/Library/Logs", "~/Library/Caches",
                         "~/Library/Application Support"]
  end

  # Stop the real-time monitor (installed with `supertimor watch --install`) and the menu bar app
  uninstall launchctl: "com.supertimor.watch",
            quit:      "local.supertimor.app"

  # Quarantined files live in Application Support/supertimor/Quarantine: zap moves them to the Trash.
  # SuperTimor was called MacScan before 1.2.0, so zap also removes MacScan's leftovers.
  zap trash: [
    "~/.config/macscan",
    "~/.config/supertimor",
    "~/Library/Application Support/macscan",
    "~/Library/Application Support/supertimor",
    "~/Library/Caches/macscan",
    "~/Library/Caches/supertimor",
    "~/Library/LaunchAgents/com.macscan.watch.plist",
    "~/Library/LaunchAgents/com.supertimor.watch.plist",
    "~/Library/Logs/macscan.log",
    "~/Library/Logs/supertimor.log",
    "~/Library/Preferences/local.macscan.app.plist",
    "~/Library/Preferences/local.supertimor.app.plist",
  ]
end
