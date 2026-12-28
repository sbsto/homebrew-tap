class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.14"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.14/inko-darwin-arm64.tar.gz"
      sha256 "bca2787493b6e69cef0523243d698c5c23e6d1b473100515a2e9307891b68396"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.14/inko-darwin-amd64.tar.gz"
      sha256 "b25bd636509668afb697ee098021f408a6ed558080fe0a46298d3a97ad0ac753"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.14/inko-linux-amd64.tar.gz"
      sha256 "2f0688b43babbc9f1d51e24b20ed8d5d81716492ef03d2bc7a73fc87667c88fb"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.14/inko-linux-arm64.tar.gz"
      sha256 "a6b37b475652a613c4b052c1fcb7837dac5a7e6b6d3c3835be0d5e83f9415dbc"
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
