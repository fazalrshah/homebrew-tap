cask "auto-pause-mac-apps" do
  version "1.2.0"
  sha256 "e6b34446847d65a1696059ebd713f5c5d253e3e268a9624b3ca28048dcc8af92"

  url "https://github.com/fazalrshah/auto-pause-mac-apps/releases/download/v#{version}/AutoPauseMacApps-#{version}.dmg",
      verified: "github.com/fazalrshah/auto-pause-mac-apps/"
  name "Auto Pause Mac Apps"
  desc "Pause apps you're not using and reclaim their RAM"
  homepage "https://github.com/fazalrshah/auto-pause-mac-apps"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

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
