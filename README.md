# Homebrew tap for Perch

[Perch](https://perch.ishanmalu.dev/) puts clipboard history, window tiling, a better
Alt-Tab and more in your Mac's menu bar.

```bash
brew tap ishanmalu/tap
brew trust ishanmalu/tap
brew install --cask perch
xattr -dr com.apple.quarantine /Applications/Perch.app
```

Homebrew asks you to trust any tap that isn't its own. The last line is needed because
Perch isn't notarized. To update later, run `brew upgrade --cask perch`.

Source and issues: [ishanmalu/Perch](https://github.com/ishanmalu/Perch).
