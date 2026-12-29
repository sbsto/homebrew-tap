cask "paraflow" do
  version "1.0.1"
  sha256 "06e7ef4fa8622deacfa974daeccbb8f9064ca6763823011475a89b4fea24f983"

  url "https://github.com/sbsto/homebrew-tap/releases/download/paraflow-v#{version}/Paraflow-#{version}-arm64.zip"
  name "Paraflow"
  desc "Local voice dictation for Apple Silicon powered by Parakeet on the ANE"
  homepage "https://github.com/sbsto/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Paraflow.app"

  zap trash: [
    "~/Library/Application Support/ParakeetFlow",
    "~/Library/Caches/com.parakeetflow.app",
    "~/Library/Preferences/com.parakeetflow.app.plist",
  ]

  caveats <<~EOS
    Paraflow.app is ad-hoc signed and not notarized yet.
    On first launch on macOS Sonoma or later, either:
      - Open System Settings > Privacy & Security and click "Open Anyway", or
      - Run: xattr -dr com.apple.quarantine /Applications/Paraflow.app

    If switching from a local build, re-toggle Accessibility and Microphone
    permissions in System Settings > Privacy & Security for /Applications/Paraflow.app.
  EOS
end
