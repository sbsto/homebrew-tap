class Embo < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.1.2/embo-darwin-arm64.tar.gz"
      sha256 "6fdc7df104166d470be56d368cd7ba2e91fbade985813ccce0a9dbcc9ff7521b"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.1.2/embo-darwin-amd64.tar.gz"
      sha256 "c823783f42516b74ded92df8a98b73533ecf91e348b9e62a1b7d9e9ec77745cd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.1.2/embo-linux-amd64.tar.gz"
      sha256 "5b6cb7a2f258c809dfb1036e415aa3162e2c89a8ae42253697f76c802799bfb1"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.1.2/embo-linux-arm64.tar.gz"
      sha256 "b7a9ed7ebadde5004d290f7d3b752a786779efcffbcdb0d3e8cde0a071c17b53"
    end
  end

  def install
    bin.install "embo"
    bin.install_symlink "embo" => "mgr" if OS.mac?
  end

  def caveats
    return "Run embo serve to start the hub in the foreground." if OS.linux?

    <<~EOS
      Install Rex and sign in to OpenCode, Codex or agy.
      Run embo init in a local Rex terminal to set up your hub.
    EOS
  end
end
