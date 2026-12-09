class Wayu < Formula
  desc "Shell configuration management CLI — PATH, aliases, env vars, plugins"
  homepage "https://github.com/dvrd/wayu"
  version "11.0.0"
  license "MIT"

  # Prebuilt binaries: macOS arm64 + x86_64 (15.0 and later),
  # Linux x86_64 + arm64.
  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v11.0.0/wayu-macos-arm64.tar.gz"
      sha256 "9dcb3f822dbcdf0a8345ad706c547b230443f8b6b0d9fa107667153768aacf6b"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v11.0.0/wayu-macos-amd64.tar.gz"
      sha256 "6cc1950f8154f370dc81ecb1d27a32e5291b18f10db3b498556da633af45e0e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v11.0.0/wayu-linux-arm64.tar.gz"
      sha256 "df7520d0629baa6999ed69fa7ae38140d12fcbc4ae0f6103b73a0e7537dc9333"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v11.0.0/wayu-linux-amd64.tar.gz"
      sha256 "35927ad7dab1560e859d02e3f70b67881746a6b1332f809da24f658e5643cd02"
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
