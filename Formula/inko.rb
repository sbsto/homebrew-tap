class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.34"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.34/inko-darwin-arm64.tar.gz"
      sha256 "d2ba534b76605e513a4919f4b734c9bcb5a8e1212488edd4c156a2bc1d6fb34a"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.34/inko-darwin-amd64.tar.gz"
      sha256 "07cd03641981ff5ac6360bb3e6e07b2e265fe3a72a68fdac122b8f18249f2c41"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.34/inko-linux-amd64.tar.gz"
      sha256 "b7da85f56b37edd15b4b9edf754b30e6de100d745dfe00773ba16d8f06f49207"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.34/inko-linux-arm64.tar.gz"
      sha256 "0c02f26a431205e5e5c32741d803053ed7dd4e65c79cb000acc92f4396ff1e95"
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
