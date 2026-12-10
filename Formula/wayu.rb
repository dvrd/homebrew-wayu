class Wayu < Formula
  desc "Shell configuration management CLI — PATH, aliases, env vars, plugins"
  homepage "https://github.com/dvrd/wayu"
  version "13.0.0"
  license "MIT"

  # Prebuilt binaries: macOS arm64 + x86_64 (15.0 and later),
  # Linux x86_64 + arm64.
  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v13.0.0/wayu-macos-arm64.tar.gz"
      sha256 "f85279c08d6d4c8d422114d6617949f1f0750165bcf796594e8a5b423a475450"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v13.0.0/wayu-macos-amd64.tar.gz"
      sha256 "30b92c5548b1c6c813bd0f04ef7c29b82b80db59ccbe2bf512ac3218d6530fc9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v13.0.0/wayu-linux-arm64.tar.gz"
      sha256 "31b73c365fea70f751e8aa9bcf2264950338e9dbe41a8f3c06ebe871159000c5"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v13.0.0/wayu-linux-amd64.tar.gz"
      sha256 "833c1995a7bbcfdf2fa23e89478c7772db4c96cbadf2cc1b8b5cc25a6dfbec84"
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
