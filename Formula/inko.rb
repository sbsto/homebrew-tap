class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.5"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.5/inko-darwin-arm64.tar.gz"
      sha256 "c43c44794995b3b673ad31ce468b1abeb13389754fbc3764a26c191d815d4d68"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.5/inko-darwin-amd64.tar.gz"
      sha256 "7391a3734ebc0d10469c345ca0252cf267e513eed59e24acaa977e4d35b138e3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.5/inko-linux-amd64.tar.gz"
      sha256 "ff76c5529ccfe107a8a5108856a5433a209db7cdd5c49846795ebb44832b0bdc"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.5/inko-linux-arm64.tar.gz"
      sha256 "00e573bbe2a95d4938554bd9fe997e0a883ee4a46923f8c4ae6e9603268d78c1"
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
