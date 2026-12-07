cask "ioruba" do
  arch arm: "aarch64", intel: "x64"

  version "1.11.2"
  sha256 arm:   "ad58a626eb5cbcb506cb19eb2d88c794b42d39a62a283a6c1b3fea6e0ec69785",
         intel: "0c0ba7411bc1454a707c472231fd75a68c2451c4f32c098fcbb918b546fd5d0f"

  url "https://github.com/bernardopg/ioruba/releases/download/v1.11.2/Ioruba_1.11.2_#{arch}.app.tar.gz",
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
