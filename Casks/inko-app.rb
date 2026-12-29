cask "inko-app" do
  version "0.1.32"
  sha256 "bfc0444f481322ea767a31d8634eb7071d683edcb44014cd71fd3aef183ccb91"

  url "https://github.com/sbsto/homebrew-tap/releases/download/inko-app-v#{version}/Inko-#{version}-universal.zip"
  name "Inko"
  desc "Native app for running a team of AI agents"
  homepage "https://github.com/sbsto/homebrew-tap"

  depends_on macos: :sequoia

  app "Inko.app"
  binary "#{appdir}/Inko.app/Contents/Helpers/inko"

  zap trash: [
    "~/Library/Caches/com.sbsto.sable.mac",
    "~/Library/Preferences/com.sbsto.sable.mac.plist",
  ]

  caveats <<~EOS
    Inko.app is ad-hoc signed and not notarized yet.
    On first launch on macOS Sequoia, either:
      - Open System Settings > Privacy & Security and click "Open Anyway", or
      - Run: xattr -dr com.apple.quarantine /Applications/Inko.app
  EOS
end
