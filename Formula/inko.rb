class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.42"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.42/inko-darwin-arm64.tar.gz"
      sha256 "c535fed35a5ee93bc6a02a604b6a68096723e9572112b7e3081be435fa95ae15"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.42/inko-darwin-amd64.tar.gz"
      sha256 "5e6001393d6d056e375f6d52ce718c2abe62046c12d0805e6064800e7aab036d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.42/inko-linux-amd64.tar.gz"
      sha256 "ebde6865c3aca97869b64266c5433525500cdeb5d11571e0561e390fa32d889c"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.42/inko-linux-arm64.tar.gz"
      sha256 "ae7820167b2b99950308b7e414fdbd8f2f27e78f65e4e0eb31fe9a3fba59d63e"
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
