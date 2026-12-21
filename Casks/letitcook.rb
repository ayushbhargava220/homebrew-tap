cask "letitcook" do
  version "0.2.0"
  sha256 "c799bb8b443abfc69a156405c06a5b20a53c401796247036db98c5d833304671"

  url "https://github.com/ayushbhargava220/letitcook/releases/download/v#{version}/LetItCook.zip"
  name "letitcook"
  desc "Keeps your Mac awake with the lid closed while AI coding agents work"
  homepage "https://github.com/ayushbhargava220/letitcook"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "LetItCook.app"

  # The beta build is not notarized yet. Clear the download quarantine so macOS
  # doesn't block the first launch. The zip's SHA-256 is still checked above.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/LetItCook.app"]
  end

  uninstall launchctl: "com.letitcook.watchdog",
            quit:      "com.letitcook.app",
            # Remove letitcook's sudoers rule in the same step that restores sleep.
            # (Homebrew runs `sudo -E`, which that narrow rule doesn't allow, so the
            # rule must not be the one sudo matches.)
            script:    {
              executable: "/bin/sh",
              args:       ["-c", "/bin/rm -f /etc/sudoers.d/letitcook; /usr/bin/pmset -a disablesleep 0"],
              sudo:       true,
            },
            delete:    "/etc/sudoers.d/letitcook"

  zap trash: [
    "~/.letitcook",
    "~/Library/Application Support/LetItCook",
    "~/Library/LaunchAgents/com.letitcook.watchdog.plist",
    "~/Library/Preferences/com.letitcook.app.plist",
  ]
end
