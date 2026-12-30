class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.40"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.40/inko-darwin-arm64.tar.gz"
      sha256 "d9df18569c60cdb38a4bb79bba807a9830f93402684179c676cf4f0555b3c345"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.40/inko-darwin-amd64.tar.gz"
      sha256 "2dbe76e80b0b6617cb8a559fa2072d2da356b9b2bdcc3c4ae51c357c5f1b23d9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.40/inko-linux-amd64.tar.gz"
      sha256 "59baa70372050dfffe65559fd29748f402cfd2bfed39495072279a3a42edb3d7"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.40/inko-linux-arm64.tar.gz"
      sha256 "4bda7820788b38acae980bd0a0c552b6dd35273c7ac1f4b246f6590d29f7e3c9"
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
