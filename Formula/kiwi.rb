class Kiwi < Formula
  desc "Run portable macOS key mappings"
  homepage "https://github.com/cesarferreira/kiwi"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cesarferreira/kiwi/releases/download/v0.6.0/kiwi-aarch64-apple-darwin.tar.gz"
      sha256 "0a29ef9f95c44f7eea3e18c913b5eb5211b0d7e8a34ac3646304e273503247fc"
    else
      url "https://github.com/cesarferreira/kiwi/releases/download/v0.6.0/kiwi-x86_64-apple-darwin.tar.gz"
      sha256 "456257fbbd7ac48796151b2bdfbb311cd775dab86692622d8bd99597072ad582"
    end
  end

  def install
    bin.install "kiwi"
  end

  test do
    system bin/"kiwi", "--help"
  end
end
