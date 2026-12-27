class Inko < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.6"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.6/inko-darwin-arm64.tar.gz"
      sha256 "377182500ba50298864ddd0b161095fcff6960df6034694f47e01557b8bbcd32"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.6/inko-darwin-amd64.tar.gz"
      sha256 "2cf87ae788313342a6aba310c6d64db9cb639345ee9fecf726d411b0ba512f2e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.6/inko-linux-amd64.tar.gz"
      sha256 "dfafa3d3f390fa7649569cb47ab61d554fa880a82689e89a5d859df834fc95ca"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.6/inko-linux-arm64.tar.gz"
      sha256 "9549aee6fc97d125e39a4e81d4a85b55d06781e39f22fb9307a4e2094db20d9f"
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
