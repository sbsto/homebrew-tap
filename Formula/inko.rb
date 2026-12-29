class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.37"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.37/inko-darwin-arm64.tar.gz"
      sha256 "4deeff2dc744e87fd730f0efcaf3ce9918667def0958525b3b1a1bfcdffc3d1a"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.37/inko-darwin-amd64.tar.gz"
      sha256 "f50715bb76a15653f799d23841cba633320df9c9ff4846c606b89a8e186988d4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.37/inko-linux-amd64.tar.gz"
      sha256 "d33285ad18eb36a35bb15b166bf7daa709ca4c506b0757f48a8abc9f2d022bbe"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.37/inko-linux-arm64.tar.gz"
      sha256 "4c3f37415554329e6b56a4482c52a51e57e573f287cc354d6627c0c7174306ad"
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
