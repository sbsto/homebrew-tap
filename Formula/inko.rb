class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.15"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.15/inko-darwin-arm64.tar.gz"
      sha256 "a6b997ea2ca728f7b73242aff72a438356b9d7d29fd6da644dc8fbda029ccf99"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.15/inko-darwin-amd64.tar.gz"
      sha256 "34b5a5a871962f250d11f0a2f12e0ba45b85c89fa88542b1aefa61336e0fe871"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.15/inko-linux-amd64.tar.gz"
      sha256 "c3d333c1b082409eab78875c8df96cc0c86c7430f70f0a18f2c17c9399f518b2"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.15/inko-linux-arm64.tar.gz"
      sha256 "acb3802c13bd3b3b1cc92f6c5df9b4cce90c8395c1d47a266464ca9e8024cf3c"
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
