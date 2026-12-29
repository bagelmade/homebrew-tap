cask "canopy" do
  version "0.1.12"
  sha256 "6e6e1f8416fbe4de75b39ee563c006954a028cc071f4b29695421709c98ef154"

  url "https://downloads.bagelmade.com/v#{version}/Canopy-#{version}-arm64.dmg"
  name "Canopy"
  desc "Encrypted wireless virtual microphone, 60 FPS Mac display viewer, and voice companion for iOS & macOS"
  homepage "https://bagelmade.com/canopy/"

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
