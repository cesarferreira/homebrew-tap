class Stax < Formula
  desc "Fast stacked Git branches and PRs"
  homepage "https://github.com/cesarferreira/stax"
  version "0.123.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cesarferreira/stax/releases/download/v0.123.1/stax-aarch64-apple-darwin.tar.gz"
      sha256 "9fb1d7946d86fab1e3ee7d3e004fbf76c71eef5bd9f55eee20d23f431dbf621b"
    else
      url "https://github.com/cesarferreira/stax/releases/download/v0.123.1/stax-x86_64-apple-darwin.tar.gz"
      sha256 "a523e2e043d86002d24baa9e832944623cd3dc3367aeb83e26c8106874d57965"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cesarferreira/stax/releases/download/v0.123.1/stax-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ecdd7f7b198142c942e2170dd5e4236782ccb2887dfa2b369ba2b95c59080c9"
    else
      url "https://github.com/cesarferreira/stax/releases/download/v0.123.1/stax-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "790373d7a0d54825c86dfc5cf361e62d0c6925fd8583f196171558e56110bdd4"
    end
  end

  def install
    bin.install "stax"
  end

  test do
    system "#{bin}/stax", "--help"
  end
end
