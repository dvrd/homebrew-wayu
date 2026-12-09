class Wayu < Formula
  desc "Shell configuration management CLI — PATH, aliases, env vars, plugins"
  homepage "https://github.com/dvrd/wayu"
  version "12.0.0"
  license "MIT"

  # Prebuilt binaries: macOS arm64 + x86_64 (15.0 and later),
  # Linux x86_64 + arm64.
  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v12.0.0/wayu-macos-arm64.tar.gz"
      sha256 "e49ae7e426cbd6c376c52f16b6d6af5f57384c38f1d40a65634ff94efb9d8cc6"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v12.0.0/wayu-macos-amd64.tar.gz"
      sha256 "2e9f2f987af818dbadfff78cae99ae1e202a83f63bdf9534007a3851ebfd7a99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v12.0.0/wayu-linux-arm64.tar.gz"
      sha256 "26dec730ff0e79fcb713acd679cbe54c247d64dff52ffb632a99d0a63fa7dbe1"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v12.0.0/wayu-linux-amd64.tar.gz"
      sha256 "5a2b91a9111b7af90e6fa8089031604cf35796de78da46d6b53376c1d60cf56b"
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
