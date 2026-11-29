cask "openclack" do
  version "0.2.2"
  sha256 "36e58e007613f6057b495f18b63ae688b08f98bbf69c00f4c3009bc9bccfab32"

  url "https://github.com/9Ashwin/OpenClack/releases/download/v#{version}/OpenClack-macOS-Universal.dmg"
  name "OpenClack"
  desc "Lightweight native macOS & Windows keyboard & mouse synced desktop companion"
  homepage "https://github.com/9Ashwin/OpenClack"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "OpenClack.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/OpenClack.app"],
                   must_succeed: false
  end

  uninstall quit: "com.openclack.desktop"

  zap trash: [
    "~/Library/Application Support/OpenClack",
    "~/Library/LaunchAgents/com.openclack.desktop.plist",
    "~/Library/Preferences/com.openclack.desktop.plist",
  ]

  caveats <<~EOS
    OpenClack is open-source software without Apple commercial notarization.
    Quarantine attributes are cleared automatically during installation.

    To enable global keyboard & mouse reactions on macOS, please grant
    OpenClack permission in:
      System Settings -> Privacy & Security -> Input Monitoring
  EOS
end
