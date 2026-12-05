# Written by scripts/homebrew-formula.mjs in MykytaStel/hexscope from the
# checksums release v0.25.0 carries. Edit that script, not this file.
class Hexscope < Formula
  desc "See what a file gives away before you send it, and save a clean copy"
  homepage "https://hexscope.org"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/MykytaStel/hexscope/releases/download/v0.25.0/hexscope-0.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "d2e0a40811cb11149bf7d43085dbef81a49d89c67ef9b8115b7cd496de689f46"
    end
    on_intel do
      url "https://github.com/MykytaStel/hexscope/releases/download/v0.25.0/hexscope-0.25.0-x86_64-apple-darwin.tar.gz"
      sha256 "3439163fe5e06a7464abef19beed8dff850a6b75b1bf356c095f37f1a1768ee1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MykytaStel/hexscope/releases/download/v0.25.0/hexscope-0.25.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bfaa3592ec3a96540de461f54a718afda3178d9ff00c8e88017c036b96b0d6a0"
    end
    on_intel do
      url "https://github.com/MykytaStel/hexscope/releases/download/v0.25.0/hexscope-0.25.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "135f055aefffdfbfab8e154450f6bb5a9b83415d0de1d6d8c516dd8d2818573c"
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
