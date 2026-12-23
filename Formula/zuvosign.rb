class Zuvosign < Formula
  desc "Send documents for signature from the command-line"
  homepage "https://zuvosign.com"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/zuvosign/zuvosign-node/releases/download/v0.2.0/zuvosign-0.2.0-darwin-arm64.tar.gz"
      sha256 "129764fd40bab5f194fe2fc645e6e439267f747144d75074db198cb846fa2a21"
    end
    on_intel do
      url "https://github.com/zuvosign/zuvosign-node/releases/download/v0.2.0/zuvosign-0.2.0-darwin-x64.tar.gz"
      sha256 "8f0a58693a87925c1f9ea41f64d3970e6086ff5fca04b0edd2c12270763f831d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuvosign/zuvosign-node/releases/download/v0.2.0/zuvosign-0.2.0-linux-arm64.tar.gz"
      sha256 "17674c5a4a4c94fc549a75c2baef11c4556eee55523bec663de9673872993d08"
    end
    on_intel do
      url "https://github.com/zuvosign/zuvosign-node/releases/download/v0.2.0/zuvosign-0.2.0-linux-x64.tar.gz"
      sha256 "5bbe4c7372ce7f6cd78e6e68d5132a3c6df0a9f19d900dafafc0b90d37757fcc"
    end
  end

  def install
    bin.install "zuvosign"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zuvosign --version")
    assert_match "ZUVOSIGN_API_KEY", shell_output("#{bin}/zuvosign whoami 2>&1", 2)
  end
end
