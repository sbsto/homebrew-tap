class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.32"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.32/inko-darwin-arm64.tar.gz"
      sha256 "141a7ed2250e73399dd7287ec2571b480049c505df9a7d441dc971dc7e13bd1a"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.32/inko-darwin-amd64.tar.gz"
      sha256 "1fdfdae5e75001b9b75cc14400ee7c884446d44146ca1ca8ec5764a58a503252"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.32/inko-linux-amd64.tar.gz"
      sha256 "868957c4074a570be5be782b4fb445202dea26c2d9a39456a275e64f695f5226"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.32/inko-linux-arm64.tar.gz"
      sha256 "5389b009c5341e539d7a8bd5bb4a7573610e3aa154326665f4f6aec363d07b1e"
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
