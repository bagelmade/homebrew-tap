cask "canopy" do
  version "0.1.10"
  sha256 "ac39625c7b909b35d0707877d4af62ef3d524d2210d9527d88c6b27eb53c3480"

  url "https://downloads.flycanopy.app/v#{version}/Canopy-#{version}-arm64.dmg"
  name "Canopy"
  desc "Encrypted wireless virtual microphone, 60 FPS Mac display viewer, and voice companion for iOS & macOS"
  homepage "https://flycanopy.app"

  depends_on macos: ">= :golden_gate"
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
    "~/Library/Preferences/com.flycanopy.canopy.mac.plist",
  ]
end
