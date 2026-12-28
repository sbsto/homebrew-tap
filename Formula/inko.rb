class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.9"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.9/inko-darwin-arm64.tar.gz"
      sha256 "0e6661b258067d6211ce6186bb78320ce34539157785feabbbdbfbff995360d5"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.9/inko-darwin-amd64.tar.gz"
      sha256 "eaa6a19a55afe1e47169a3d06c6e5cc1686a28772a221f252b003923e3fd58ec"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.9/inko-linux-amd64.tar.gz"
      sha256 "37d12dcf64769aa3296b4db7fcad0aa95fee616b916e3232971641a21b16cd3b"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.9/inko-linux-arm64.tar.gz"
      sha256 "4fa5af46092a41f733617a26ca2370d85b370c422d85357a587bcf7764eb69cc"
    end
  end

  def install
    bin.install "inko"
    bin.install_symlink "inko" => "embo"
    bin.install_symlink "inko" => "mgr" if OS.mac?
  end

  def caveats
    return "Run inko serve to start the hub in the foreground." if OS.linux?

    <<~EOS
      Install Rex and sign in to OpenCode, Codex or agy.
      Run inko init in a local Rex terminal to set up your hub.
    EOS
  end
end
