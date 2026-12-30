class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.41"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.41/inko-darwin-arm64.tar.gz"
      sha256 "68d5aa04cbcd1e27b07278555184e9826946194d0074a4084ff4a47c5efdb8c9"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.41/inko-darwin-amd64.tar.gz"
      sha256 "cd5eafcfa9ce100223c328224e25c52086bcbedc325b1a801713ed1069d1634f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.41/inko-linux-amd64.tar.gz"
      sha256 "7074cabe9216b8fe14896ae52d5926cbb2591358d5f9e9bef6a73d18353a2700"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.41/inko-linux-arm64.tar.gz"
      sha256 "ac80f281d716e7c7c601c08ed832cacfa8046313b118cb7a45d96de2514052e9"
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
