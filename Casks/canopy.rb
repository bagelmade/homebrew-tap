cask "canopy" do
  version "0.1.0"
  sha256 "b64d43fb5b652092c0868b79bf8644c2a5c8943d37e09f818debe1416cb23a1a"

  url "https://downloads.flycanopy.app/v#{version}/Canopy-#{version}-arm64.dmg"
  name "Canopy"
  desc "Encrypted wireless virtual microphone, 60 FPS Mac display viewer, and voice companion for iOS & macOS"
  homepage "https://flycanopy.app"

  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Canopy.app"

  caveats <<~EOS
    Open Canopy.app to run the guided setup assistant:
      1. Click "Install Driver" once to register the Canopy Virtual Mic CoreAudio HAL driver.
      2. Grant Screen Recording and Accessibility permissions.
      3. Pair your iPhone using the 6-digit one-time code or QR code.
  EOS

  zap trash: [
    "~/Library/Application Support/Canopy",
    "~/Library/Preferences/com.masonhuemmer.canopy.mac.plist",
  ]
end
