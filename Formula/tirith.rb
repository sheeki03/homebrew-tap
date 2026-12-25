class Tirith < Formula
  desc "Terminal security - catches homograph attacks, pipe-to-shell, ANSI injection"
  homepage "https://github.com/sheeki03/tirith"
  license "AGPL-3.0-only"
  version "0.5.1"

  on_macos do
    on_arm do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.1/tirith-aarch64-apple-darwin.tar.gz"
      sha256 "2d8dbfe0478cdcfbcf07564063c418e82c3178fad826bef785a400eec27bf12f"
    end
    on_intel do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.1/tirith-x86_64-apple-darwin.tar.gz"
      sha256 "9622fb066f3ed1e678a3dea8b2b1e359dfe83890d4a13fd6d35938c3e81cf96f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.1/tirith-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ad9dc2e756bace009de2c66e888b022181ebb780956a08e693e5bce92fab8bc5"
    end
    on_intel do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.1/tirith-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36c2a65786ede926d3e1f259c4c19adb49b55514aa9c897d295ffff3bffe9a4d"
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
