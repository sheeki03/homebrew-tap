class Tirith < Formula
  desc "Terminal security - catches homograph attacks, pipe-to-shell, ANSI injection"
  homepage "https://github.com/sheeki03/tirith"
  license "AGPL-3.0-only"
  version "0.5.3"

  on_macos do
    on_arm do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.3/tirith-aarch64-apple-darwin.tar.gz"
      sha256 "e601d58aad83c712792ed0dfa1d314b21867436cdaffb4df8a5b7940688a26c3"
    end
    on_intel do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.3/tirith-x86_64-apple-darwin.tar.gz"
      sha256 "509cdfb55c6cca16a73be1a96de88255bbba82410b5656552c188b527797da3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.3/tirith-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d09132beea94d1d084a3e41353629f50c25068e8d522289ef14a05f61f717e8c"
    end
    on_intel do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.3/tirith-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4780890465ab6231dab3954bd6b27362647909f2b3cadd66d851826d38a7c544"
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
      Activate tirith by adding to your shell profile:

        zsh  (~/.zshrc):                        eval "$(tirith init)"
        bash (~/.bashrc):                       eval "$(tirith init)"
        fish (~/.config/fish/config.fish):      tirith init | source

      Then restart your terminal or run: source ~/.zshrc

      Verify: tirith doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tirith --version")
    system bin/"tirith", "doctor"
  end
end
