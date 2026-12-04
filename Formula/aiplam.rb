class Aiplam < Formula
  desc "Links AI playbook artifacts into the folders coding agents read them from"
  homepage "https://aiplam.arxila.io"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arxila/aiplam/releases/download/v1.2.0/aiplam-1.2.0-darwin-arm64.tar.gz"
      sha256 "c8faed482df861b12f2bd8712966796c1a09b7738813433d2917ba1c7710cb41"
    end
    on_intel do
      url "https://github.com/arxila/aiplam/releases/download/v1.2.0/aiplam-1.2.0-darwin-amd64.tar.gz"
      sha256 "0957ef7fcd8c7aad46eef6ddaebd2d9368e7511263526dce8f1aa1d78cdce8dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arxila/aiplam/releases/download/v1.2.0/aiplam-1.2.0-linux-arm64.tar.gz"
      sha256 "f16dc1f118530898ba1a118e792cae9278c0b54f53adedc40600a7c64f94fb15"
    end
    on_intel do
      url "https://github.com/arxila/aiplam/releases/download/v1.2.0/aiplam-1.2.0-linux-amd64.tar.gz"
      sha256 "a8bc63a7b4edd2168d1ce0a7b4b0a3c72ca6788a20d5b62f4ebc68854c41b135"
    end
  end

  def install
    bin.install "aiplam"
  end

  test do
    assert_match "aiplam #{version}", shell_output("#{bin}/aiplam --version")
  end
end
