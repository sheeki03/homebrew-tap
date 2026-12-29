class Tirith < Formula
  desc "Terminal security - catches homograph attacks, pipe-to-shell, ANSI injection"
  homepage "https://github.com/sheeki03/tirith"
  license "AGPL-3.0-only"
  version "0.5.5"

  on_macos do
    on_arm do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.5/tirith-aarch64-apple-darwin.tar.gz"
      sha256 "ebb72193a4f78a51ab804f455a0f4f4e08b702d5b5c3831758c6224d7be13366"
    end
    on_intel do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.5/tirith-x86_64-apple-darwin.tar.gz"
      sha256 "363e280905434927daa4eb72d6588613920f0927e20a75a1ada3aec40890a1b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.5/tirith-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e7bfb2312e4b8814b572987d188bfe175e4bd40ea6abd6b7a16e793c9b8ecb7a"
    end
    on_intel do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.5/tirith-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "66c9f98c811465d8ff9a9cf589de4bb8a5e796230e66a13756fecb697a428c38"
    end
  end

  def install
    bin.install "tirith"

    # Completions (pre-generated, shipped in archive)
    bash_completion.install "completions/tirith.bash"
    zsh_completion.install "completions/_tirith"
    fish_completion.install "completions/tirith.fish"

    # Man page (pre-generated, shipped in archive)
    man1.install "man/tirith.1"
  end

  def caveats
    <<~EOS
      First installation: protect your terminal (zsh, bash or fish) with
        tirith setup recommended
      Add --dry-run to see the changes first. You can undo them later.
      Then open a new terminal and run:
        tirith status

      After an upgrade: close the open terminals, open a new one, then run
        tirith doctor
      It names the agent hooks that need a refresh. If new Bash terminals
      only warn, run:
        tirith doctor --reset-bash-safe-mode
      Then open another Bash terminal and check blocking with:
        tirith doctor --verify-shell
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tirith --version")
    system bin/"tirith", "doctor"
  end
end
