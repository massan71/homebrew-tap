cask "powabar" do
  version "0.4.0"
  sha256 "42b12c41c3bc8f31c24ddcbaa4c723c870adf1d556eec1e3fb50f61f6e649606"

  url "https://github.com/massan71/PowaBar/releases/download/v#{version}/PowaBar-#{version}.zip"
  name "PowaBar"
  desc "Arc-style sidebar for any browser with spaces, live tabs and Claude"
  homepage "https://github.com/massan71/PowaBar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "PowaBar.app"

  # The app is signed with its own certificate and not notarized: without this,
  # Gatekeeper refuses to open it after a download.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/PowaBar.app"],
        must_succeed: false
  end

  # The app keeps running in the menu bar and starts at login, so quit it first.
  uninstall quit: "io.github.massan71.powabar"

  # The Anthropic API key, if any, stays in the login Keychain ("PowaBar" item).
  zap trash: [
    "~/Library/Application Support/PowaBar",
    "~/Library/Preferences/io.github.massan71.powabar.plist",
  ]
end
