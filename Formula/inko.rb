class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.30"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.30/inko-darwin-arm64.tar.gz"
      sha256 "5fc3c099cebd561e2569a07bed09afc1e671a4315460a5e6ed5d6fa3f0200f8e"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.30/inko-darwin-amd64.tar.gz"
      sha256 "f08a5ca49ca8c1cb705cc7f12680d0e9742dee27f17b0d1f6cd1c249e313b802"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.30/inko-linux-amd64.tar.gz"
      sha256 "64264e7c5835ada22b825b2213e77f8cce1e6d54934d052a3928eb19777c040a"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.30/inko-linux-arm64.tar.gz"
      sha256 "14b4597aa9aad883a994236ee9514935a26a16f80078eafe634b0372d7a5cdf1"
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
