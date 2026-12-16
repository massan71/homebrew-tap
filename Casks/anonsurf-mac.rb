cask "anonsurf-mac" do
  version "0.3.0"
  sha256 "424c6d6718ea58a951fa5eb0667ff48f7518e433aecb1199a266f4b13a8af0a7"

  url "https://github.com/massan71/anonsurf-mac/releases/download/v#{version}/AnonSurf-#{version}.zip"
  name "AnonSurf"
  desc "Route traffic through Tor with a pf kill switch, from the menu bar or CLI"
  homepage "https://github.com/massan71/anonsurf-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "tor"
  depends_on macos: :ventura

  app "AnonSurf.app"
  binary "#{appdir}/AnonSurf.app/Contents/MacOS/AnonSurf", target: "anonsurf-mac"

  # The app is ad-hoc signed and not notarized: without this, Gatekeeper
  # refuses to open it after a download.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/AnonSurf.app"],
        must_succeed: false
  end

  uninstall quit: "net.sangalli.anonsurf-mac"

  zap trash: "~/Library/Preferences/net.sangalli.anonsurf-mac.plist"

  caveats <<~EOS
    AnonSurf changes your firewall (pf), DNS and proxy settings, so starting
    and stopping it asks for an administrator password.

    Before uninstalling, run:
      sudo anonsurf-mac uninstall
    to restore your network settings and remove the _anonsurf user and
    /var/db/anonsurf-mac.
  EOS
end
