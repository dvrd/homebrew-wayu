class Wayu < Formula
  desc "Shell configuration management CLI — PATH, aliases, env vars, plugins"
  homepage "https://github.com/dvrd/wayu"
  version "14.0.0"
  license "MIT"

  # Prebuilt binaries: macOS arm64 + x86_64 (15.0 and later),
  # Linux x86_64 + arm64.
  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v14.0.0/wayu-macos-arm64.tar.gz"
      sha256 "19537773e1a722247a7e48e6d003ef9fe5cfb4025f436f22c2032b9a1d43f787"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v14.0.0/wayu-macos-amd64.tar.gz"
      sha256 "5f66e74f1d5b0075fad07b769d9c183e1b97cc5607ed41958207e2576ea71313"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v14.0.0/wayu-linux-arm64.tar.gz"
      sha256 "2b7c53828340e5dde7e94c41d8a38c24b389f3071b720a3711429c79d852e8e0"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v14.0.0/wayu-linux-amd64.tar.gz"
      sha256 "25b2aebc7d2346ce4eb4c3dac3886259de3d16cbee205d974a2e6de94fd4a8db"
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
