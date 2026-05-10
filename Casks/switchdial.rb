cask "switchdial" do
  version "0.0.1"

  on_arm do
    url "https://github.com/nickvalcke/switchdial/releases/download/v#{version}/switchdial-#{version}-arm64.dmg"
    sha256 "28ae8849067c5ae39778aa4156ad6bd3ecc7801491070c46a0f6716367ee17b7"
  end
  on_intel do
    url "https://github.com/nickvalcke/switchdial/releases/download/v#{version}/switchdial-#{version}.dmg"
    sha256 "3c93055105dd70a4bd8b9c4e39274876a8c26c553d55a46c183c7bd6446bf7e3"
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
