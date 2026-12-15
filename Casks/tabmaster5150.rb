cask "tabmaster5150" do
  version "0.4.1"
  sha256 "b0e330b450b4aab6dd03f11a941dcbf447e5d2f1b55c35762b612d26924bd3f7"

  url "https://github.com/massan71/Tabmaster5150/releases/download/v#{version}/TabMaster5150-#{version}.zip"
  name "TabMaster5150"
  desc "Guitar tab and sheet music reader (Guitar Pro, MusicXML, MIDI, ASCII tabs)"
  homepage "https://github.com/massan71/Tabmaster5150"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "TabMaster5150.app"

  # The app has no Apple Developer ID and is not notarized: after installing,
  # sign it locally (ad-hoc) on this Mac and remove the quarantine flag, so
  # macOS opens it without the "damaged" or Gatekeeper warnings.
  postflight_steps do
    run "/usr/bin/codesign",
        args:         ["--force", "--deep", "--sign", "-", "{{appdir}}/TabMaster5150.app"],
        must_succeed: false
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/TabMaster5150.app"],
        must_succeed: false
  end

  uninstall quit: "net.sangalli.tabmaster5150"

  # The Claude API key is kept in the login Keychain (service "TabMaster5150"),
  # which zap does not remove.
  zap trash: [
    "~/Downloads/TabMaster5150",
    "~/Library/Application Support/TabMaster5150",
    "~/Library/Caches/net.sangalli.tabmaster5150",
    "~/Library/Preferences/net.sangalli.tabmaster5150.plist",
    "~/Library/Saved Application State/net.sangalli.tabmaster5150.savedState",
  ]
end
