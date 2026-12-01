cask "ioruba" do
  arch arm: "aarch64", intel: "x64"

  version "1.10.6"
  sha256 arm:   "8f85a14a4eb2dd62f59a68efb2d46404c76e1c718a61a75bac29b074a67dd8fa",
         intel: "85248c4d9be15356f5fba689e3f529d14f9ba290440cdbb090fc5a9262e71f4a"

  url "https://github.com/bernardopg/ioruba/releases/download/v1.10.6/Ioruba_1.10.6_#{arch}.app.tar.gz",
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
