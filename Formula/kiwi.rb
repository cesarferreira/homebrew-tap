class Kiwi < Formula
  desc "Run portable macOS key mappings"
  homepage "https://github.com/cesarferreira/kiwi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cesarferreira/kiwi/releases/download/v0.6.1/kiwi-aarch64-apple-darwin.tar.gz"
      sha256 "4dd3ed479de25da7aab4d5b9acc99d4d62593f0b008b2926e8be023ad4238068"
    else
      url "https://github.com/cesarferreira/kiwi/releases/download/v0.6.1/kiwi-x86_64-apple-darwin.tar.gz"
      sha256 "a1e635802afb99989b710507afad374c4ed735cfbc27b991ffdc249fc341876f"
    end
  end

  def install
    bin.install "kiwi"
  end

  test do
    system bin/"kiwi", "--help"
  end
end
