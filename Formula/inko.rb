class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.8"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.8/inko-darwin-arm64.tar.gz"
      sha256 "c34fb1c316914327779a11b3d2f7868a98c3f30c29f5e112ee058d2d00e504b7"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.8/inko-darwin-amd64.tar.gz"
      sha256 "da7719abed5b888ca6550953829f548f027e01a6571c72e2651fc6c94c585b00"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.8/inko-linux-amd64.tar.gz"
      sha256 "a22343de66b964e3b448d31ed38f6c76914943dbc2bf47a7d05a88a02af7df2b"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.8/inko-linux-arm64.tar.gz"
      sha256 "01089fd489b393b9274f5bbc394875dd4eef24402712a8d6c2c5ba9808396f42"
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
