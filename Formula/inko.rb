class Inko < Formula
  desc "Run a team of AI agents on your Mac or Linux machine"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.27"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.27/inko-darwin-arm64.tar.gz"
      sha256 "0c342f50db007c4e52bfad264355015c0e2e8d8b2e03137a0f09c7ff18fc8fd8"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.27/inko-darwin-amd64.tar.gz"
      sha256 "349c2e3e66a1b123e4dc84faca389982b2b9861fb1b3d8a45c9445f99b55b455"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.27/inko-linux-amd64.tar.gz"
      sha256 "64faa02b370b6cd833eb63119db72b4bd2a8d8e9dc70666b82cbf24492423a55"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.27/inko-linux-arm64.tar.gz"
      sha256 "acaaf2e957c42a3c9fbd069e0be4ddb4fb3c0acd7e81e57c3bfacc86e9404039"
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
