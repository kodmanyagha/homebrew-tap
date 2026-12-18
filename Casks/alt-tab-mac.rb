# SPDX-License-Identifier: GPL-3.0-or-later

cask "alt-tab-mac" do
  version "0.2.4"
  sha256 "e2062f73fb75c8362316ab2fd4fdfb5bc53587a31bf30ffddf8e9b0b1e54d957"

  url "https://github.com/kodmanyagha/alt-tab-mac/releases/download/v#{version}/alt-tab-mac-#{version}-universal.zip"
  name "alt-tab-mac"
  desc "Fast, window-based app switcher"
  homepage "https://github.com/kodmanyagha/alt-tab-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "alt-tab-mac.app"

  uninstall quit: "emirbugra.alttabmac.app"

  zap trash: [
    "~/Library/Application Support/alt-tab-mac",
    "~/Library/LaunchAgents/emirbugra.alttabmac.app.plist",
    "~/Library/Logs/alt-tab-mac.log",
  ]

  caveats <<~EOS
    alt-tab-mac is not notarized by Apple. If macOS refuses to open it, run:
      xattr -dr com.apple.quarantine "#{appdir}/alt-tab-mac.app"
    or right-click the app in Finder and choose "Open".

    Then grant Accessibility permission (System Settings → Privacy & Security
    → Accessibility). Window previews also need Screen Recording permission.
  EOS
end
