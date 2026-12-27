class Embo < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.4"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.4/embo-darwin-arm64.tar.gz"
      sha256 "7d45e6551f958daf211c0a4c5afc81ae602c44f62c8c763e887da7f43a61a87d"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.4/embo-darwin-amd64.tar.gz"
      sha256 "09d0a0606e1756c86b5aefaa02a2fc1ff91869cdf10cf46d22e7bd65a106d41b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.4/embo-linux-amd64.tar.gz"
      sha256 "016ab0eb96b7a51931112748fba27894dac69009be9a47e233cc84b1f1b88d8e"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.4/embo-linux-arm64.tar.gz"
      sha256 "741a37d4a3529e016f414b4df9b014e0ad5a1307e0a2637e33ff89e020f400b2"
    end
  end

  def install
    bin.install "embo"
    bin.install_symlink "embo" => "mgr" if OS.mac?
  end

  def caveats
    return "Run embo serve to start the hub in the foreground." if OS.linux?

    <<~EOS
      Install Rex and sign in to OpenCode, Codex or agy.
      Run embo init in a local Rex terminal to set up your hub.
    EOS
  end
end
