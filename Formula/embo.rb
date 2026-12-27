class Embo < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.1.1/embo-darwin-arm64.tar.gz"
      sha256 "433380fb8bd6ad6326178c8cf70fe8d0b17c8937c0ba03d7d23be809a5926dde"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.1.1/embo-darwin-amd64.tar.gz"
      sha256 "9fb8be32fe2e8f386befffc79d4865da89fabc47191db58b9bd4edc82c471041"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.1.1/embo-linux-amd64.tar.gz"
      sha256 "3b5ac7f0a6cd93008dc4d7f6f67b63661d4d1880a80b30bfbfa41528f0ff372c"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.1.1/embo-linux-arm64.tar.gz"
      sha256 "79df09992d685bf66d68ac899b802d7e56c17b5261a95d20e0fada3c7800bc9a"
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
