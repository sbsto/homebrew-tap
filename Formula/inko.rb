class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.35"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.35/inko-darwin-arm64.tar.gz"
      sha256 "2618dc107ad4746a6dc7bebbedab6f67c5e9e1d1fe1fb2b35408eb6a77148de2"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.35/inko-darwin-amd64.tar.gz"
      sha256 "5b102072385810a6237c959717324eae2ef5e349fff0159f007f191bd9437b36"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.35/inko-linux-amd64.tar.gz"
      sha256 "2eb0acea51b732d0dd5c016f588caf7846505c3bf526643a94f5e2ac837b2a5b"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.35/inko-linux-arm64.tar.gz"
      sha256 "db5cf0275c2986d39c68ad4a94024751fc268cd936b398f7cad19a35fd4bd65f"
    end
  end

  def install
    bin.install "inko", "inko-phone-bridge"
    bin.install_symlink "inko" => "embo"
    bin.install_symlink "inko" => "mgr" if OS.mac?
  end

  def caveats
    return "Run inko serve to start the hub in the foreground." if OS.linux?

    <<~EOS
      Sign in to OpenCode, Codex or agy.
      Run inko init to set up your hub.
      To pair an iPhone, sign in to Tailscale and run inko pair on your Mac.
    EOS
  end
end
