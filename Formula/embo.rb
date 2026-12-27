class Embo < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.2"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.2/embo-darwin-arm64.tar.gz"
      sha256 "4dadf09c289b25e274468157fa11203900ceee6df0afdff78639d6d6953a4ccb"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.2/embo-darwin-amd64.tar.gz"
      sha256 "7dbe3c4c2e8a8c93ea48ef66a0e88d403cdaf9c159b5fe9604725e013c37033b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.2/embo-linux-amd64.tar.gz"
      sha256 "10fb1fb2a155706e338011206b4e68772e53a82037a579dbcd42e4b1d6f8eaec"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.2/embo-linux-arm64.tar.gz"
      sha256 "af31bc80795d4083ccb8aa61dd280dd1904fde25ca59905ef3823d543a07aa5b"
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
