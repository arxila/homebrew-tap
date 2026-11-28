class Aiplam < Formula
  desc "Links AI playbook artifacts into the folders coding agents read them from"
  homepage "https://aiplam.arxila.io"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arxila/aiplam/releases/download/v1.0.0/aiplam-1.0.0-darwin-arm64.tar.gz"
      sha256 "fd7b152715f3bb20e692246c14d3add344c9947baf65a199ce6ad46d9e5741a4"
    end
    on_intel do
      url "https://github.com/arxila/aiplam/releases/download/v1.0.0/aiplam-1.0.0-darwin-amd64.tar.gz"
      sha256 "b4a8430a8393b338817d9ba910a0f515077bb0559bdadf726c1cab91d4554234"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arxila/aiplam/releases/download/v1.0.0/aiplam-1.0.0-linux-arm64.tar.gz"
      sha256 "4b40be0e7d51b5d295f74fec081fc4f9dd609ffe748fe7b9f65a06da447c6bdb"
    end
    on_intel do
      url "https://github.com/arxila/aiplam/releases/download/v1.0.0/aiplam-1.0.0-linux-amd64.tar.gz"
      sha256 "2c7ede4371cfc7a002461a9b1d7f3e567f0a8312780da06f914893930ed5820e"
    end
  end

  def install
    bin.install "aiplam"
  end

  test do
    assert_match "aiplam #{version}", shell_output("#{bin}/aiplam --version")
  end
end
