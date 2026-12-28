class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.26"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.26/inko-darwin-arm64.tar.gz"
      sha256 "4738e333a23474e1299d9bf814c806641c0708c4759390e2dd01de04f3dfa0a8"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.26/inko-darwin-amd64.tar.gz"
      sha256 "794acf2f00e66815252d54ed987cf8e6535506ccc42836b6cfd2c6359825ce7e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.26/inko-linux-amd64.tar.gz"
      sha256 "22a4291d692c0e23abda8247d283822a2eff3a91526cd425106bc284d8007844"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.26/inko-linux-arm64.tar.gz"
      sha256 "46886aadc5bf367918e3039beba4c5828e226526df94b5f2f8e1501cb15cc6ea"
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
