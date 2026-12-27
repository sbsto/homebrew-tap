class Embo < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  url "https://github.com/sbsto/homebrew-tap/releases/download/v0.1.0/embo-darwin-arm64.tar.gz"
  version "0.1.0"
  sha256 "9ad0b28fbb6c0c0fb54600d3dcdffada3ebd9f9e91b646569410f437b1f04b78"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "embo"
    bin.install_symlink "embo" => "mgr"
  end

  def caveats
    <<~EOS
      Install Rex and sign in to OpenCode, Codex or agy.
      Run embo init in a local Rex terminal to set up your hub.
    EOS
  end
end
