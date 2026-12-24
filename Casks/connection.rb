cask "connection" do
  version "1.2"
  sha256 "c3761c33326e86c3f9281726b7ab5cc59e2e87263e58c4f59f4e53d7cfeb6344"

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
