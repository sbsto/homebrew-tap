class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.39"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.39/inko-darwin-arm64.tar.gz"
      sha256 "524988d6300042fd88cd9a408b5cd3408a74175ffa7a708a6803fb0450f7e2c3"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.39/inko-darwin-amd64.tar.gz"
      sha256 "38745c46134f9f9b2dc24237eb91d93741fafdcfc884b1944ca0f6a3084e28e3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.39/inko-linux-amd64.tar.gz"
      sha256 "59f70af6bf405ed3d6e561c025f9b92f037b2ce1653d30bf09b38d6ecd0bc469"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.39/inko-linux-arm64.tar.gz"
      sha256 "6a8546f6b73bd218032c58448c03cffe19af3c6215ba0a2fe6693e4237d2819d"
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
