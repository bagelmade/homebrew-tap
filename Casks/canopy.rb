cask "canopy" do
  version "0.1.9"
  sha256 "5fa12068c64a957df0089100542711733ea37f84bb0148efe3ba8d366fd51232"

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
