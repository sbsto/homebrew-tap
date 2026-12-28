class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.19"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.19/inko-darwin-arm64.tar.gz"
      sha256 "e88f505daef547aa4bb2b55731c36738ca9a08a5587f0fdfc1ec3751dfbf6e8b"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.19/inko-darwin-amd64.tar.gz"
      sha256 "6e50978d8737f424f83bf204b3e16ed7838374a20ba78c28b83b1751a3ef2dae"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.19/inko-linux-amd64.tar.gz"
      sha256 "cf5853e0cbf460230fe586b83f83b6ee30aa7fd87ad64ccdb3b4eded7e1a3296"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.19/inko-linux-arm64.tar.gz"
      sha256 "6804494a74fc43aeeab463b99b57aa89f5ba251f78fa9caab67053f1b612b96b"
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
