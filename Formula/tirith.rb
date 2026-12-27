class Tirith < Formula
  desc "Terminal security - catches homograph attacks, pipe-to-shell, ANSI injection"
  homepage "https://github.com/sheeki03/tirith"
  license "AGPL-3.0-only"
  version "0.5.4"

  on_macos do
    on_arm do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.4/tirith-aarch64-apple-darwin.tar.gz"
      sha256 "fbdf227a3dddda26aa5a4251e56363761676ebe1338a1efef35c279b8b69449d"
    end
    on_intel do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.4/tirith-x86_64-apple-darwin.tar.gz"
      sha256 "70bd6dffbb6d463c42643ee6125fa539b790f4198c5e13af75edccf04867e999"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.4/tirith-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3b43029c3d009213f9f6985b20bcd64344c9a39c982be574e1245a4d5a353329"
    end
    on_intel do
      url "https://github.com/sheeki03/tirith/releases/download/v0.5.4/tirith-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78356ae13f7d41e41458e6ec4c512f214dd05b39e0e61595d55a868ec4ee8ff8"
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

      After an upgrade: open a new terminal, then run
        tirith doctor
      It names the agent hooks that need a refresh.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tirith --version")
    system bin/"tirith", "doctor"
  end
end
