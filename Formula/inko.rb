class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.23"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.23/inko-darwin-arm64.tar.gz"
      sha256 "69f64901d8588e88703845c4a4e6fa74626acba09e1aabf98daff440180bf313"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.23/inko-darwin-amd64.tar.gz"
      sha256 "32da6a9f3b98df9a11b995681f3faa4e2545c58132f5dc1d260b9b04532a830d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.23/inko-linux-amd64.tar.gz"
      sha256 "1a0bf2840fd3f28adb514a332b2ce947744e017f72b0efe56419a2485711f1a2"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.23/inko-linux-arm64.tar.gz"
      sha256 "a8e211cbe0d7ab948be3a3137162659282fd73cd639cb61f18ec8f888a88a843"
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
