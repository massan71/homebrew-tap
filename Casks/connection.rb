cask "connection" do
  version "1.0"
  sha256 "bf0d05625355f3dac454c560905e5ce3d054b8e18b280dedb51b82e9660061c5"

  url "https://github.com/massan71/connection/releases/download/v#{version}/Connection-#{version}.zip"
  name "Connection"
  desc "Two-pane file transfer for FTP, SFTP, S3, WebDAV and cloud drives"
  homepage "https://github.com/massan71/connection"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Connection.app"

  # The app is ad-hoc signed and not notarized: without this, Gatekeeper
  # refuses to open it after a download.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Connection.app"],
        must_succeed: false
  end

  uninstall quit: "app.connection.mac"

  # Passwords and keys stay in the login Keychain ("Connection ..." items).
  zap trash: [
    "~/Library/Application Support/Connection",
    "~/Library/Preferences/app.connection.mac.plist",
  ]
end
