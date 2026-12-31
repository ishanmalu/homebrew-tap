cask "perch" do
  version "1.12.0"
  sha256 "458b97c5fa5192a29f5f950b16fa0a51f0a7f27dd6d428d33c404ab203e2ec82"

  url "https://github.com/ishanmalu/Perch/releases/download/v#{version}/Perch-#{version}.dmg"
  name "Perch"
  desc "Menu bar utility for window tiling, clipboard history, and system tools"
  homepage "https://perch.ishanmalu.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Minimum version; the string form is deprecated in current Homebrew.
  depends_on macos: :sonoma

  app "Perch.app"

  uninstall quit: "com.ishanmalu.perch"

  # The charge-limit helper goes here and not in `uninstall`, which Homebrew
  # also runs on every upgrade and would switch the limit off each time.
  zap launchctl: "com.ishanmalu.perch.charge",
      delete:    [
        "/Library/Application Support/Perch",
        "/Library/LaunchDaemons/com.ishanmalu.perch.charge.plist",
      ],
      trash:     [
        "~/Library/Application Support/Perch",
        "~/Library/Caches/com.ishanmalu.perch",
        "~/Library/Preferences/com.ishanmalu.perch.plist",
      ]

  caveats <<~EOS
    Window management, the switcher and the cleaning modes need permission
    under System Settings -> Privacy & Security. The page is "Accessibility"
    up to macOS 26 and "System & App Protection Override" from macOS 27.3.

    If you use the battery charge limit, turn it off in Perch before
    uninstalling, or uninstall with --zap. Its helper stays otherwise.
  EOS
end
