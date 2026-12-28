class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.16"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.16/inko-darwin-arm64.tar.gz"
      sha256 "3a0dd8ce1f0ab7b63fd6de1168fb7711b1f9dd6dd62d6171975a1b675d78bc15"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.16/inko-darwin-amd64.tar.gz"
      sha256 "0b902789434ad45e57c2a777b8a112d591c5593232f0d377c9a271b3c73a06a3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.16/inko-linux-amd64.tar.gz"
      sha256 "5e48012c1ed81c74ad23029cefe923130f4117ea75f2f5b19fd6089b976c6be7"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.16/inko-linux-arm64.tar.gz"
      sha256 "cd518b8da5d7f420b74765093d2f1173a9de7792aac4fcd70069282fc801f118"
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
