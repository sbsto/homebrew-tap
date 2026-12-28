cask "inko-app" do
  version "0.1.26"
  sha256 "ed6a1c12cb106980a6f382692c7206a8caeeb445d5d2098b376490b08523ac6f"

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
