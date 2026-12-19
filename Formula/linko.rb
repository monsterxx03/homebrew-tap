class Linko < Formula
  desc "A CLI tool for something"
  homepage "https://github.com/monsterxx03/linko"
  version "v0.7.0"

  on_macos do
    if Hardware::CPU.arch == :arm64
      url "https://github.com/monsterxx03/linko/releases/download/v0.7.0/linko-darwin-arm64"
      sha256 "0069a6df32df5db292f86fb70494e269dac07e6af19bd2d13ad35edddf2f59fc"
    else
      url "https://github.com/monsterxx03/linko/releases/download/v0.7.0/linko-darwin-amd64"
      sha256 "5212067ff1ca343c9ea4b00e7ad45f6db6fd1da1a5ee33fe2f7c7d1175cf69e3"
    end
  end

  on_linux do
    if Hardware::CPU.arch == :arm64
      url "https://github.com/monsterxx03/linko/releases/download/v0.7.0/linko-linux-arm64"
      sha256 "0a0f5cd321c01784cadb91ace7c0f34a7fb7ef316a91a4ca5717c8dfd698ddad"
    else
      url "https://github.com/monsterxx03/linko/releases/download/v0.7.0/linko-linux-amd64"
      sha256 "f1e77e6c2790040a367c23810eb248f9c5aaaa2b60322c365ca7d80ea45575b5"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arch == :arm64 ? "arm64" : "amd64"
    bin.install "linko-#{os}-#{arch}" => "linko"
  end

  test do
    assert_match "linko", shell_output("#{bin}/linko --version")
  end
end
