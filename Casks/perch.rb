cask "perch" do
  version "1.12.2"
  sha256 "c78894c0789178e93c70bf445a242c39b5b01b669bd227e49973b49be3bd3488"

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
