class Wayu < Formula
  desc "Shell configuration management CLI — PATH, aliases, env vars, plugins"
  homepage "https://github.com/dvrd/wayu"
  version "10.0.0"
  license "MIT"

  # Prebuilt binaries: macOS arm64 + x86_64 (15.0 and later),
  # Linux x86_64 + arm64.
  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v10.0.0/wayu-macos-arm64.tar.gz"
      sha256 "cdda46a4b34ccc631bb5a1395539885c0ce3c91248fbaf3dcd04bd02f01222c7"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v10.0.0/wayu-macos-amd64.tar.gz"
      sha256 "e56da6b89015ae81a5038350ac5ba1aca89b6e7ecc68af0f2d5b223ee70d1843"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v10.0.0/wayu-linux-arm64.tar.gz"
      sha256 "4bfa5d54f9366dc739196e514f8882c5f791040625e7f73cab012c2dce44e19b"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v10.0.0/wayu-linux-amd64.tar.gz"
      sha256 "f14ba106409c14d683a396769c185534b4d764a5a858af12e08d838d15295ed7"
    end
  end

  def install
    bin.install "wayu"
  end

  def caveats
    <<~EOS
      Set wayu up by running:
        wayu init

      It creates ~/.config/wayu (wayu.toml) and the data dir
      ~/.local/share/wayu, and offers to add the line that loads wayu to
      your shell rc file. To add it yourself:
        zsh  (~/.zshrc):
          source "${WAYU_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/wayu}/init.zsh"
        bash (~/.bash_profile or ~/.bashrc):
          source "${WAYU_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/wayu}/init.bash"
        fish: see "Shell setup" in https://github.com/dvrd/wayu#shell-setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wayu version")
  end
end
