class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.31"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.31/inko-darwin-arm64.tar.gz"
      sha256 "f264417570266b710f73e0b2c8d44c2c97d14d8d6bd77ae35ec75c948c849e9b"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.31/inko-darwin-amd64.tar.gz"
      sha256 "410bf8d93bd4ca08bf72d95855c2e5d63a5a33326b5a292d3196c89d6e70dfce"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.31/inko-linux-amd64.tar.gz"
      sha256 "71b2858d21bcca586dc4b687d3c210876e198cb4efbeca5c8be0ee6e2cc52dcf"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.31/inko-linux-arm64.tar.gz"
      sha256 "f7f9d8d03aa1484a13c93237db4d695846917b01eb013f6dc027c0b2d948ea27"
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
