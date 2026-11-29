cask "openclack" do
  version "0.2.3"
  sha256 "67a942120fb91e232cf07c984e9056947b9ff205b2a2c08bf121589c46f399ca"

  url "https://github.com/9Ashwin/OpenClack/releases/download/v#{version}/OpenClack-macOS-Universal.dmg"
  name "OpenClack"
  desc "Lightweight native keyboard and mouse synced desktop companion"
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
