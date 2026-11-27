class Wayu < Formula
  desc "Shell configuration management CLI — PATH, aliases, env vars, plugins"
  homepage "https://github.com/dvrd/wayu"
  version "9.0.0"
  license "MIT"

  # Prebuilt binaries: macOS arm64 + x86_64 (15.0 and later),
  # Linux x86_64 + arm64.
  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v9.0.0/wayu-macos-arm64.tar.gz"
      sha256 "751ccee43190ce505176b5ee1c4ea4d034f122c72317c569ad60960cfb2c6da9"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v9.0.0/wayu-macos-amd64.tar.gz"
      sha256 "cdf8c542688f3b106eab53c18eb78279602be80e0964166153e7f0c946a7b6d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v9.0.0/wayu-linux-arm64.tar.gz"
      sha256 "e7c8ac9bcae3cc007c8a068110aaef4b1692b228b74ff1940936d0683dcddcf4"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v9.0.0/wayu-linux-amd64.tar.gz"
      sha256 "d19de711a3ad263c0f0017240c5e91fea57b954e4346a246e364ffd325b828e2"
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
