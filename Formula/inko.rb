class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.7"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.7/inko-darwin-arm64.tar.gz"
      sha256 "2bffe8fa73416a238a67bfeca66050288419f929a4d45029d5cb058fbda681b1"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.7/inko-darwin-amd64.tar.gz"
      sha256 "aac65b99f1d4ed48a2ceb61b743607d9163f01c3945b8882ceb3b9a18dce2f44"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.7/inko-linux-amd64.tar.gz"
      sha256 "996a68044ee4857006edfc32a86dee3d10a21f50554fc99492c165056a6f28a3"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.7/inko-linux-arm64.tar.gz"
      sha256 "80091ca5b5371015301f0878c23d2a48f6107aa303c9263ccf32ff63b82a0c44"
    end
  end

  def install
    bin.install "inko"
    bin.install_symlink "inko" => "embo"
    bin.install_symlink "inko" => "mgr" if OS.mac?
  end

  def caveats
    return "Run inko serve to start the hub in the foreground." if OS.linux?

    <<~EOS
      Install Rex and sign in to OpenCode, Codex or agy.
      Run inko init in a local Rex terminal to set up your hub.
    EOS
  end
end
