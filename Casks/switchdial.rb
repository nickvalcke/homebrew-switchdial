cask "switchdial" do
  version "0.0.2"

  on_arm do
    url "https://github.com/nickvalcke/switchdial/releases/download/v#{version}/switchdial-#{version}-arm64.dmg"
    sha256 "fcec8b8a9a10f2659030e7ce403b6dd5efc129e2daa6549b26d4e2bcbf9f2267"
  end
  on_intel do
    url "https://github.com/nickvalcke/switchdial/releases/download/v#{version}/switchdial-#{version}.dmg"
    sha256 "afda93af2798bb1c436d13c1952488e3a1b6ffe620e14db7d57de75d8852d856"
  end

  name "switchdial"
  desc "Radial app switcher for macOS"
  homepage "https://github.com/nickvalcke/switchdial"

  app "switchdial.app"

  zap trash: [
    "~/Library/Application Support/switchdial",
    "~/Library/Preferences/dev.workbench.switchdial.plist",
    "~/Library/Saved Application State/dev.workbench.switchdial.savedState",
  ]
end
