cask "letitcook" do
  version "0.1.0"
  sha256 "eadded82e8fcc22fe0df6a3df78ceabd987bf48dc3cd3b3e836a3b8bd8deeedc"

  url "https://github.com/ayushbhargava220/letitcook/releases/download/v#{version}/LetItCook.zip"
  name "letitcook"
  desc "Keeps your Mac awake with the lid closed while AI coding agents work"
  homepage "https://github.com/ayushbhargava220/letitcook"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "LetItCook.app"

  # The beta build is not notarized yet. Clear the download quarantine so macOS
  # doesn't block the first launch. The zip's SHA-256 is still checked above.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/LetItCook.app"]
  end

  uninstall launchctl: "com.letitcook.watchdog",
            quit:      "com.letitcook.app",
            script:    {
              executable: "/usr/bin/pmset",
              args:       ["-a", "disablesleep", "0"],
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
