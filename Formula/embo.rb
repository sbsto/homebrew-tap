class Embo < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.0/embo-darwin-arm64.tar.gz"
      sha256 "6e0441b95ca635242acc21fd101b80bc9155e99d35c8d4f7c2ca636010e31729"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.0/embo-darwin-amd64.tar.gz"
      sha256 "de716bc425ce606c0d98d1d2dfcc8441acd1afca5a5da490e3aeb1f3ba124080"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.0/embo-linux-amd64.tar.gz"
      sha256 "634377c15b23e22394f68260402c73219a84c5ae008c1d24c64ac2b9855fd97a"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.0/embo-linux-arm64.tar.gz"
      sha256 "3e468d18ccf82a4c47b424d908d221372c3d50838a6c98d6e46185452592c015"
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
