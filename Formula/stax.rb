class Stax < Formula
  desc "Fast stacked Git branches and PRs"
  homepage "https://github.com/cesarferreira/stax"
  version "0.122.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cesarferreira/stax/releases/download/v0.122.0/stax-aarch64-apple-darwin.tar.gz"
      sha256 "0f71f0477ef8f7018b07d828fb4c320994e4044da405e0087e7da4f689a25460"
    else
      url "https://github.com/cesarferreira/stax/releases/download/v0.122.0/stax-x86_64-apple-darwin.tar.gz"
      sha256 "a0af9ab283ad1d79e45ca7c4a527367dd5ae80848e8cc628c64245e4b7348097"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cesarferreira/stax/releases/download/v0.122.0/stax-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0a1335baac0aa59564979c3ac1b0a30653d9bcceb1b9f73b386d6fb7976cef5"
    else
      url "https://github.com/cesarferreira/stax/releases/download/v0.122.0/stax-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d8e75abc3469435d8a473f3344bd74543f513964ab380257385c72bb608f816"
    end
  end

  def install
    bin.install "stax"
  end

  test do
    system "#{bin}/stax", "--help"
  end
end
