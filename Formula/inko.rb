class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.33"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.33/inko-darwin-arm64.tar.gz"
      sha256 "9e49f3ae83bb2bef73525a45865ca3ac35cbcaebce56d9df62a8e3cc67d8ab9c"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.33/inko-darwin-amd64.tar.gz"
      sha256 "75f6e4dab1f96f54dfe52f1da3a57f36703109683ec80a217621ce4514fe1276"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.33/inko-linux-amd64.tar.gz"
      sha256 "4e4165ca78139d6321eb246fb18127714378a809c13144d3c198cc1c80b4ca1e"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.33/inko-linux-arm64.tar.gz"
      sha256 "7a2145318884e931cb53376b0c29fd12e41163f10a4fab3981074ec758cfe1b4"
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
