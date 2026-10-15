# fazalrshah/tap

Homebrew tap for [Auto Pause Mac Apps](https://github.com/fazalrshah/auto-pause-mac-apps).

```bash
brew tap fazalrshah/tap
brew trust --cask fazalrshah/tap/auto-pause-mac-apps
brew install --cask auto-pause-mac-apps
```

Recent Homebrew versions refuse to load casks from third-party taps until you trust them
explicitly, which is why the middle step is needed.

Installing this way clears the download quarantine flag, so the app opens without the
"Apple could not verify..." dialog you get from a manual DMG download.

Prefer a single command? Use the installer instead:

```bash
curl -fsSL https://raw.githubusercontent.com/fazalrshah/auto-pause-mac-apps/main/install.sh | bash
```

To update:

```bash
brew upgrade --cask auto-pause-mac-apps
```

<!-- fazalshah-personal-site:start -->
## Author and engineering notes

Published by [Fazal Shah](https://fazalshah.com/). Explore my local AI experiments, Mac hardware test notes, agent engineering articles, and public tools on my [personal website](https://fazalshah.com/).

[All public repositories](https://github.com/fazalrshah?tab=repositories) · [YouTube builds and walkthroughs](https://www.youtube.com/@fazalrshah)
<!-- fazalshah-personal-site:end -->
