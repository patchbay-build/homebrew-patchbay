# homebrew-patchbay

Homebrew tap for [Patchbay](https://patchbay.build/), a macOS app that runs Claude Code, Codex and Gemini CLI sessions as panes in one window.

```sh
brew tap patchbay-build/patchbay
brew trust --cask patchbay-build/patchbay/patchbay
brew install --cask patchbay-build/patchbay/patchbay
```

Homebrew asks you to trust any cask that does not come from its official taps (`brew trust`); that is the second line. Nothing installs until you run the third.

Apple silicon, macOS 13 (Ventura) or later. The build is signed with an Apple Developer ID and notarized by Apple.

- Patchbay updates itself from inside the app (`auto_updates true`), so `brew upgrade` is rarely needed; `brew upgrade --cask patchbay-build/patchbay/patchbay` still works.
- `brew uninstall --cask patchbay-build/patchbay/patchbay` removes the app. `brew uninstall --zap --cask patchbay-build/patchbay/patchbay` also removes its data, logs, caches and preferences.
- `Casks/patchbay.rb` is updated by `.github/workflows/update-cask.yml` every six hours to match the latest published release. Edit nothing by hand.
