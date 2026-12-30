class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.44"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.44/inko-darwin-arm64.tar.gz"
      sha256 "f0c3dba26c6b7e06c2071d4ba9f5dc7b93d50f6b26f9d91c2692182d7ca0bc3d"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.44/inko-darwin-amd64.tar.gz"
      sha256 "81fc8a92a3c69fa57ddb81c22affcd06662431ed8ac67505eda8d3388e4f80d7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.44/inko-linux-amd64.tar.gz"
      sha256 "e59a04fe97b6b87375d2c1277c2279b49310362663a282e1b4e198c351fb132a"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.44/inko-linux-arm64.tar.gz"
      sha256 "51adf6632e0a3ed972329105c92a4d871eb99a61cf219d435ad642fc3ab4b26f"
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
