class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.12"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.12/inko-darwin-arm64.tar.gz"
      sha256 "e70a4f65b2993baca8bb7de04499c437f28eceb290e7e095e81e2003f58ff698"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.12/inko-darwin-amd64.tar.gz"
      sha256 "bbb9290ca3cedddeb183025313248df0f99cb80540c1a4c17cbcaed7cb227f7b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.12/inko-linux-amd64.tar.gz"
      sha256 "b5a4083cd0752eed3f64cd4f1a48b2a66a17a410747700e5b2856c24a03be335"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.12/inko-linux-arm64.tar.gz"
      sha256 "715b068300fa45398c4990e08845976980e3f1181010082eae637886718639df"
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
