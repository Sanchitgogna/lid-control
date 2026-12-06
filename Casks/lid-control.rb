cask "lid-control" do
  version "1.4.0"
  sha256 "8f2b1c62e423dd8b3e3f7954a2519a5088c41b237c4c2f479047c82167d89144"

  url "https://github.com/Sanchitgogna/lid-control/releases/download/v#{version}/LidControl.dmg"
  name "Lid Control"
  desc "Menu bar app to keep your Mac awake with the lid closed"
  homepage "https://github.com/Sanchitgogna/lid-control"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Lid Control.app"

  # The app isn't notarized by Apple; clear the download quarantine so it opens normally.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Lid Control.app"]
  end

  # Put sleep back to normal and remove the optional password-free rule.
  uninstall quit:   "local.lidcontrol",
            script: {
              executable: "/usr/bin/pmset",
              args:       ["-a", "disablesleep", "0"],
              sudo:       true,
            },
            delete: "/etc/sudoers.d/lidcontrol"

  zap trash: "~/Library/Preferences/local.lidcontrol.plist"
end
