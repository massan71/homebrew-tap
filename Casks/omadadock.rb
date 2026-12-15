cask "omadadock" do
  version "1.1"
  sha256 "aceae7867d2bb7e0f0214e413a951b7004a9c648726acccaf17caf5cbb119bea"

  url "https://github.com/massan71/OmadaDock/releases/download/v#{version}/OmadaDock-#{version}.zip"
  name "OmadaDock"
  desc "Menu bar monitor for TP-Link Omada networks with security checks"
  homepage "https://github.com/massan71/OmadaDock"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "OmadaDock.app"

  # The app is ad-hoc signed and not notarized: without this, Gatekeeper
  # refuses to open it after a download.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/OmadaDock.app"],
        must_succeed: false
  end

  # The app keeps running in the menu bar, so quit it before upgrading or removing it
  uninstall quit: "local.omadadock"

  # Not sandboxed: settings, client history and log live in the user Library. The controller
  # password and the Ollama API key are in the login Keychain ("OmadaDock" items) and are not
  # removed by zap.
  zap trash: [
    "~/Library/Application Support/OmadaDock",
    "~/Library/Logs/OmadaDock.log",
    "~/Library/Preferences/local.omadadock.plist",
  ]
end
