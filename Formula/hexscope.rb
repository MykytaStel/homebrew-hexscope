# Written by scripts/homebrew-formula.mjs in MykytaStel/hexscope from the
# checksums release v0.24.0 carries. Edit that script, not this file.
class Hexscope < Formula
  desc "See what a file gives away before you send it, and save a clean copy"
  homepage "https://hexscope.org"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/MykytaStel/hexscope/releases/download/v0.24.0/hexscope-0.24.0-aarch64-apple-darwin.tar.gz"
      sha256 "6e8ee5fbcb6e22f598210590581058f75636bd35e34ebac2c0e1fb2da1613304"
    end
    on_intel do
      url "https://github.com/MykytaStel/hexscope/releases/download/v0.24.0/hexscope-0.24.0-x86_64-apple-darwin.tar.gz"
      sha256 "f29767ac49563fb10adef935e74d6d1b92a528ab3a3ed2c2a30ca8517e5ed43a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MykytaStel/hexscope/releases/download/v0.24.0/hexscope-0.24.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4636672851fced5cb8afcff9bbf618340a45135d22541853f9249b743312f9a4"
    end
    on_intel do
      url "https://github.com/MykytaStel/hexscope/releases/download/v0.24.0/hexscope-0.24.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c6d7d1e0822711b2cef5a5b8f5b8ecf3004d7f30b1396179a924bdd06c4b6df6"
    end
  end

  def install
    bin.install "hexscope"
  end

  def caveats
    <<~EOS
      To clean files from Finder's Quick Actions (or the Scripts menu of
      GNOME Files), run once:
        hexscope menu
    EOS
  end

  test do
    assert_match "hexscope #{version}", shell_output("#{bin}/hexscope --version")
  end
end
