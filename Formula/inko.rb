class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.25"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.25/inko-darwin-arm64.tar.gz"
      sha256 "4a58c436dabd5773cb8e95465176a4cd520af6fb2c274f3b5ce6914f668717a6"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.25/inko-darwin-amd64.tar.gz"
      sha256 "73945f7a0cf39c4d2713d45dcfed52c38d3667eaf947d05474936c3464a204d1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.25/inko-linux-amd64.tar.gz"
      sha256 "a7d8b3dec4212cbe7033d80200eadb4a59f2ac5c467a2144a80e8620ae22596d"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.25/inko-linux-arm64.tar.gz"
      sha256 "c25e80c15e185c2760e3360e576eb7d6e28cddd3b1fe745912289600025f0bcf"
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
      Install Rex and sign in to OpenCode, Codex or agy.
      Run inko init in a local Rex terminal to set up your hub.
      To pair an iPhone, sign in to Tailscale and run inko pair on your Mac.
    EOS
  end
end
