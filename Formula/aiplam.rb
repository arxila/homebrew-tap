class Aiplam < Formula
  desc "Links AI playbook artifacts into the folders coding agents read them from"
  homepage "https://aiplam.arxila.io"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/arxila/aiplam/releases/download/v1.3.0/aiplam-1.3.0-darwin-arm64.tar.gz"
      sha256 "20c297662dba20ebbd59ce13c3ec23803529881b100e01daef7c6b1b7fe71726"
    end
    on_intel do
      url "https://github.com/arxila/aiplam/releases/download/v1.3.0/aiplam-1.3.0-darwin-amd64.tar.gz"
      sha256 "7ba8100aa8d28a133f14a5db883b81bdce3ec4f62af67494d88d621ff9abfcd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arxila/aiplam/releases/download/v1.3.0/aiplam-1.3.0-linux-arm64.tar.gz"
      sha256 "756aa73e0e96d00779ce6e97896547b2e598dab21add6525e1db4ec46343cf54"
    end
    on_intel do
      url "https://github.com/arxila/aiplam/releases/download/v1.3.0/aiplam-1.3.0-linux-amd64.tar.gz"
      sha256 "1e0cd5bba3e4049602176265eb4f6a7f3819a7af80b0c3d32b284e000e849b9c"
    end
  end

  def install
    bin.install "aiplam"
  end

  test do
    assert_match "aiplam #{version}", shell_output("#{bin}/aiplam --version")
  end
end
