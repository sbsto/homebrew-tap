class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.17"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.17/inko-darwin-arm64.tar.gz"
      sha256 "1bc3e45634766fa655772d00d52450ab7f51245d2de4f7a411606aad69758f9c"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.17/inko-darwin-amd64.tar.gz"
      sha256 "7a333fc999ac28cc9f7753eacbe2efce73b8f792e3aeafa6c4d0b5a5755232b4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.17/inko-linux-amd64.tar.gz"
      sha256 "9fa3f37790eab545acee73b20b9b3632d3a5e2f5df1f432c860d210e4b05da82"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.17/inko-linux-arm64.tar.gz"
      sha256 "1c07f44d429bd9f67d656b182565f5e9007c0dea44e735c60f72f9face8c34da"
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
