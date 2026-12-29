class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.36"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.36/inko-darwin-arm64.tar.gz"
      sha256 "3988ec648f61fec619247e84b7273a6ef98483d91f7e020029c36eeb419dd53b"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.36/inko-darwin-amd64.tar.gz"
      sha256 "3a0fc6f4fd903a1cd2f544c790f8183429acd6d750315657142e3ee387891678"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.36/inko-linux-amd64.tar.gz"
      sha256 "ceda21fce44e41e9fec14e7d85334186be5ac7d8d7dca00fd5478b6000c394d6"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.36/inko-linux-arm64.tar.gz"
      sha256 "aa251f8292602d3996ff6fb972792f1243c51203a8913c0505eba02f3b4beae0"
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
