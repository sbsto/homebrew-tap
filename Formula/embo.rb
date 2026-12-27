class Embo < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.1/embo-darwin-arm64.tar.gz"
      sha256 "faf5fab8d8d231d632c0dcfd444d2b3bf00e3c3b14c7f4eb4944407bb712cc13"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.1/embo-darwin-amd64.tar.gz"
      sha256 "0432737cb7946cefaf6f8e014dc119887f598e6dca6c28d97812b183b98102e5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.1/embo-linux-amd64.tar.gz"
      sha256 "1bb632908881b3a15386534f9d6b0cd6e149740cee173639f0a27ece39dbf3e6"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.1/embo-linux-arm64.tar.gz"
      sha256 "f35deadc5e23ba35a49ac8e00803a1e33db7547d23e3ae338c1eeb54af55a8be"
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
