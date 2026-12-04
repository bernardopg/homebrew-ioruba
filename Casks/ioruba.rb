cask "ioruba" do
  arch arm: "aarch64", intel: "x64"

  version "1.11.1"
  sha256 arm:   "02418382e467cbbfbfbddff870fb3bc28199e8d05a3050e2fb437451db8f6fbc",
         intel: "019f514ce81e0ed3264a67b50d08e332e9653eed06f0b17a15d8125b63d367ea"

  url "https://github.com/bernardopg/ioruba/releases/download/v1.11.1/Ioruba_1.11.1_#{arch}.app.tar.gz",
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
