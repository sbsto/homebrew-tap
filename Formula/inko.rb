class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.10"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.10/inko-darwin-arm64.tar.gz"
      sha256 "c8f07ab0b15eabe74f5de41fd2567ab83a5c87f58025ca0d841e4764bd553135"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.10/inko-darwin-amd64.tar.gz"
      sha256 "4a3df90516e6a0a5d98b41b668855c28c6458d42c1ba85f24008c18c8a04c04d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.10/inko-linux-amd64.tar.gz"
      sha256 "bb6dfec5fc11f5e5ed3bbaadd5876e68053c0f205a62b34630fe654410c21897"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.10/inko-linux-arm64.tar.gz"
      sha256 "07608a581ea3681bc3d495942c4104bd3cf5e9af8f5110183f4ce48a90f04ac1"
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
