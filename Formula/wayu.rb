class Wayu < Formula
  desc "Shell configuration management CLI — PATH, aliases, env vars, plugins"
  homepage "https://github.com/dvrd/wayu"
  version "15.0.0"
  license "MIT"

  # Prebuilt binaries: macOS arm64 + x86_64 (15.0 and later),
  # Linux x86_64 + arm64.
  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v15.0.0/wayu-macos-arm64.tar.gz"
      sha256 "84cdfc424692ba01100b4cca0eb0dcf1acb92c323d16b3d51308999847336f99"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v15.0.0/wayu-macos-amd64.tar.gz"
      sha256 "043444abf786ac843d70f41f34842c8920ec0d232ab4aa05282180f1a16f0b50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dvrd/wayu/releases/download/v15.0.0/wayu-linux-arm64.tar.gz"
      sha256 "0a9a01dec57cf26b96c7537f21b9d1ed8e399a55aa2de15352189cbdb7a0580a"
    end
    on_intel do
      url "https://github.com/dvrd/wayu/releases/download/v15.0.0/wayu-linux-amd64.tar.gz"
      sha256 "93de1605470ebb955aa98f5283c8ed486d821e2e4a5546c3462b00bc7167e412"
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
