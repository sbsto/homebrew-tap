class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.24"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.24/inko-darwin-arm64.tar.gz"
      sha256 "cbf67209651660d041a41d27942793df4fad2a987de353b49ac1f0144c6f0988"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.24/inko-darwin-amd64.tar.gz"
      sha256 "794881b0bc8802c7727ba4fab7c5c7ede44d0834c975021f7e1bd3becd8b0522"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.24/inko-linux-amd64.tar.gz"
      sha256 "da6f889b2ef27a4bb9aaebe67be036e5251653689e23e8d39cc844af63ae2f39"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.24/inko-linux-arm64.tar.gz"
      sha256 "5e0362ae2a4a4b6b2c7703bb2a8085e09878e517edfe7240c7a8f70b3450f4fa"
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
