class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.29"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.29/inko-darwin-arm64.tar.gz"
      sha256 "fa60cb01ddd08e5a07e5d90075d46b6f78db306f2638694837b9e53518cfd804"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.29/inko-darwin-amd64.tar.gz"
      sha256 "0d6d5c0e4c7f2d04dffe29884ad0ce0f01f82b79a14309d23ff5e6a88335a11e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.29/inko-linux-amd64.tar.gz"
      sha256 "27edad6128b78d22d6e3941e77c87f0f2c8f68d6d9377d3067e5d1e5bd7795fa"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.29/inko-linux-arm64.tar.gz"
      sha256 "fa175a8ecc4deb6e343538e2e2fb1d400a4a358fcd4fce7a3d6934a595fb21fd"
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
      Sign in to OpenCode, Codex or agy.
      Run inko init to set up your hub.
      To pair an iPhone, sign in to Tailscale and run inko pair on your Mac.
    EOS
  end
end
