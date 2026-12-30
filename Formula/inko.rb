class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.38"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.38/inko-darwin-arm64.tar.gz"
      sha256 "8ca32881e972d79e8ad70180e785cdedbc25edf6ac00f2ed249bb513fcf1ca38"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.38/inko-darwin-amd64.tar.gz"
      sha256 "8bc03c797fd3b05ef403cb007a6ba32ff304d61bf62efbf45a4133ecb8b3d276"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.38/inko-linux-amd64.tar.gz"
      sha256 "b454d80a817ec4575bea56bdb7b8992944c6dcee0d751bfb780be380eea4ace0"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.38/inko-linux-arm64.tar.gz"
      sha256 "c6b8dafa08eb35ace62e3f6dd40b551792d65e47e6e871f6c0d4b73c72cc2aa9"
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
