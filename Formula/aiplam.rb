class Aiplam < Formula
  desc "Links AI playbook artifacts into the folders coding agents read them from"
  homepage "https://aiplam.arxila.io"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arxila/aiplam/releases/download/v1.1.0/aiplam-1.1.0-darwin-arm64.tar.gz"
      sha256 "1be51e11dc63ce5d5175c6e8965005854099d75498b5811c8960f3a499dc9929"
    end
    on_intel do
      url "https://github.com/arxila/aiplam/releases/download/v1.1.0/aiplam-1.1.0-darwin-amd64.tar.gz"
      sha256 "3a64d7ba96320e3f6a4f7b33ef054f21f0cc73fc3890b70eb95cb1ef53b59cd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arxila/aiplam/releases/download/v1.1.0/aiplam-1.1.0-linux-arm64.tar.gz"
      sha256 "4ff3948a6e6d8fcc13f36ac9a65197d33b44d66c409f3bcdfb56cf3c613fcfbd"
    end
    on_intel do
      url "https://github.com/arxila/aiplam/releases/download/v1.1.0/aiplam-1.1.0-linux-amd64.tar.gz"
      sha256 "edf78070fa15d02b0341c24811386d1798798c04d44d5c0b5bf6baeb51bf8e85"
    end
  end

  def install
    bin.install "aiplam"
  end

  test do
    assert_match "aiplam #{version}", shell_output("#{bin}/aiplam --version")
  end
end
