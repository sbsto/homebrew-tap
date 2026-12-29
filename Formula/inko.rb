class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.28"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.28/inko-darwin-arm64.tar.gz"
      sha256 "a92210a4cecdf42abfe9c17ff5695db09ee4ad8e68655fa4e3a9de67cb22aa98"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.28/inko-darwin-amd64.tar.gz"
      sha256 "23fb3c9bf2e19bba01f9abd97e0f065c95a15f40f6859dc7f2caf6249f061f71"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.28/inko-linux-amd64.tar.gz"
      sha256 "f64d6645ac0f14d632024ebd909b1455a36846630f4f1e1dc76666cddb12d699"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.28/inko-linux-arm64.tar.gz"
      sha256 "62616130acc94412ddefb355e14cfe5e6e14229cb3bd95340cf04c94c12b7652"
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
