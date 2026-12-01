cask "ioruba" do
  arch arm: "aarch64", intel: "x64"

  version "1.11.0"
  sha256 arm:   "687437d31d8a33cec54a7e89150375134f121ca7f1336a4dd461f985e99c7469",
         intel: "6d966505e5f5ec4f19c413b390e022c6e0ab095efc6a7f2f5ec576d859e9d685"

  url "https://github.com/bernardopg/ioruba/releases/download/v1.11.0/Ioruba_1.11.0_#{arch}.app.tar.gz",
      verified: "github.com/bernardopg/ioruba/"
  name "Ioruba"
  desc "Tactile audio mixer for Arduino-based control surfaces"
  homepage "https://github.com/bernardopg/ioruba"

  depends_on macos: ">= :catalina"

  app "Ioruba.app"

  # The bundle is unsigned and unnotarized by project policy, so Gatekeeper
  # would refuse to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Ioruba.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/io.ioruba.desktop",
    "~/Library/Preferences/io.ioruba.desktop.plist",
    "~/Library/Saved Application State/io.ioruba.desktop.savedState",
  ]
end
