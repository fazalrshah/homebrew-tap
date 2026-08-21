cask "auto-pause-mac-apps" do
  version "1.3.1"
  sha256 "d112a1096e0d70c594357195c3d715630033a271981368ed588b0cab1475d096"

  url "https://github.com/fazalrshah/auto-pause-mac-apps/releases/download/v#{version}/AutoPauseMacApps-#{version}.dmg",
      verified: "github.com/fazalrshah/auto-pause-mac-apps/"
  name "Auto Pause Mac Apps"
  desc "Pause apps you're not using and reclaim their RAM"
  homepage "https://github.com/fazalrshah/auto-pause-mac-apps"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Auto Pause Mac Apps.app"

  zap trash: [
    "~/Library/Application Support/Pause",
    "~/Library/Preferences/com.kodeking.AutoPauseMacApps.plist",
  ]

  caveats <<~EOS
    Auto Pause Mac Apps is free and open source, and is not notarized by Apple
    (that requires a paid Developer Program membership). Homebrew has already
    cleared the download quarantine flag, so it will open normally.

    It lives in your menu bar - look for the pause icon near the clock.
    There is no Dock icon and no window.
  EOS
end
