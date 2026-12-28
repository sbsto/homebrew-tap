class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.13"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.13/inko-darwin-arm64.tar.gz"
      sha256 "0ee47eccdf70dc76a66500e6b71f7e5e06f4cff49bfe450536cd8b20325eab53"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.13/inko-darwin-amd64.tar.gz"
      sha256 "c0c98896ca6156b31c058d1edfc655c26f754cf6f1117edcd766e239a3e18bc9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.13/inko-linux-amd64.tar.gz"
      sha256 "67468a313d90bd1287b27500e783244a056b3f44fe89a4b9d6a80a5aabb97b3c"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.13/inko-linux-arm64.tar.gz"
      sha256 "f35e5956fa2b1c40f410a6c25a485a2243f96026434ece46bfb0b1af3b58b9b1"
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
