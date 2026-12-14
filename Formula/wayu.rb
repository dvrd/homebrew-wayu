class Wayu < Formula
  desc "Shell configuration management CLI — PATH, aliases, env vars, plugins"
  homepage "https://github.com/dvrd/wayu"
  version "16.0.0"
  license "MIT"

  # Prebuilt binaries: macOS arm64 + x86_64 (15.0 and later),
  # Linux x86_64 + arm64.
  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v16.0.0/wayu-macos-arm64.tar.gz"
      sha256 "d439c9e5b1f0efead406f62ec70c072ab47b7f18bb1bfe7aff98dbcd3ee873aa"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v16.0.0/wayu-macos-amd64.tar.gz"
      sha256 "b489d5c3832e5f38ec0f25fa4e5a7cc09efd8d6e2b5d9d2a88d558cba1961702"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v16.0.0/wayu-linux-arm64.tar.gz"
      sha256 "91b43b6d39e9073b80047ba4d03d9dd9ff0367b19599b89e3027c2e012a1afd0"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v16.0.0/wayu-linux-amd64.tar.gz"
      sha256 "459aee4577a098000b66766d09bcf9c843c9fd0243c3131aa67ebd0c5bbf7b28"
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
