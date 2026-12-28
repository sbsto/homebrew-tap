class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.21"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.21/inko-darwin-arm64.tar.gz"
      sha256 "11b93e2b5d593612898328fab19af55903fab75199057c4cc48941094b24ee73"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.21/inko-darwin-amd64.tar.gz"
      sha256 "be96600a830fd6febec1aa8bc602f68a91bbe6196b29ee3264a0faedaee4b3c5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.21/inko-linux-amd64.tar.gz"
      sha256 "60d82781491ba530d4c438f6ab1c2c2194b147e8e01788cf3a2d279b42ca6a80"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.21/inko-linux-arm64.tar.gz"
      sha256 "59ec52affeb04b23230a8949c25ec811eb4da47045f930a211d7fc6e3ae33f28"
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
