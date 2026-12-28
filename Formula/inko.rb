class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.18"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.18/inko-darwin-arm64.tar.gz"
      sha256 "3549745aaaabce2a3f7766ab8cd1ecc6d05194f1c0b69e1c274eb5071498aa58"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.18/inko-darwin-amd64.tar.gz"
      sha256 "a483041f716b54544ce5e6384be83a9004bcc40284c21aaae4e492a8759c6efc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.18/inko-linux-amd64.tar.gz"
      sha256 "c7df5a448ff0b769d843e72ef15591176544869e75c03ffa55520e92006b798c"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.18/inko-linux-arm64.tar.gz"
      sha256 "1cbe8bf540a4f9faa7e073f6e19aef8303c700c1887823c23d85aab4661ffb65"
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
