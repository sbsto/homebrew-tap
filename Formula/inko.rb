class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.43"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.43/inko-darwin-arm64.tar.gz"
      sha256 "5e75a343d8cd3bd3afa34060e12fbafbb303825c84550816aee97b67fe934c33"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.43/inko-darwin-amd64.tar.gz"
      sha256 "3025536bfe393b4b71d50dfbe292154c8f7e8a4a8c1498a41286d89a27c445d4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.43/inko-linux-amd64.tar.gz"
      sha256 "a3b4fe5914d6599485710ca001e3ecfba84e298ea7cc829d70b2e73f266cffff"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.43/inko-linux-arm64.tar.gz"
      sha256 "5fba390c01333ac352bbf1ca1248c9d6926b09c68642ec831e42f941ecc91d9a"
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
