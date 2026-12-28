cask "inko-app" do
  version "0.1.15"
  sha256 "33a2427f5bc40dab7fdd652f4aae05e79bfcc429a98b9144444db0bd703a0edb"

  url "https://github.com/sbsto/homebrew-tap/releases/download/inko-app-v#{version}/Inko-#{version}-universal.zip"
  name "Inko"
  desc "Native app for running a team of AI agents"
  homepage "https://github.com/sbsto/homebrew-tap"

  depends_on macos: :sequoia

  app "Inko.app"

  zap trash: [
    "~/Library/Caches/com.sbsto.sable.mac",
    "~/Library/Preferences/com.sbsto.sable.mac.plist",
  ]

  caveats <<~EOS
    Inko.app is ad-hoc signed and not notarized yet.
    On first launch on macOS Sequoia, either:
      - Open System Settings > Privacy & Security and click "Open Anyway", or
      - Run: xattr -cr /Applications/Inko.app
  EOS
end
