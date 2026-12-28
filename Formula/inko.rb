class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.20"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.20/inko-darwin-arm64.tar.gz"
      sha256 "215b5f532b8c098575c0f69b3bfa3edc2cdf3547f08aa028440a32ab300ebc38"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.20/inko-darwin-amd64.tar.gz"
      sha256 "9adb137fa9a87ba3df933ec22fc9de633b6abf5e1a434ffacaa2f11f68a9b7c8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.20/inko-linux-amd64.tar.gz"
      sha256 "7e9dc2924de5865d1311c37986c405fbef4826cecc59d1d7b6eaacf20ad2b731"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.20/inko-linux-arm64.tar.gz"
      sha256 "7e5dba6977f9e29f87d19c3fdfa074659f4e711e1799b803151d551274b6afae"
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
