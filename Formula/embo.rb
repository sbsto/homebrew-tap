class Embo < Formula
  desc "Run a team of AI agents in Rex"
  homepage "https://github.com/sbsto/homebrew-tap"
  version "0.2.3"

  on_macos do
    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.3/embo-darwin-arm64.tar.gz"
      sha256 "66aadf3d34891e72ce07cefd03908e9f40e2acfebef6a4dae0ca1678a1283c2a"
    end

    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.3/embo-darwin-amd64.tar.gz"
      sha256 "77ffef9feffcca89c63296ffaa2105f2431c5d3d9afb0b08769a75bbcb5d6eba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.3/embo-linux-amd64.tar.gz"
      sha256 "8bd91c023e7f1c34fa648abee0ec5c8efe5ab15e913fb86450fbb6b00bf75927"
    end

    on_arm do
      url "https://github.com/sbsto/homebrew-tap/releases/download/v0.2.3/embo-linux-arm64.tar.gz"
      sha256 "4be348859feb9ea1258867c2b6ae455c1ce29704d45d8044cbede61feffb9105"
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
