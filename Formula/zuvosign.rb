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
      sha256 "010d51175ddb89f509253bd9fb7ca8a8093fadeccf976b7f2ac7b20bc39853a1"
    end
    on_intel do
      url "https://github.com/zuvosign/zuvosign-node/releases/download/v0.2.0/zuvosign-0.2.0-darwin-x64.tar.gz"
      sha256 "50707caa2f5eeb96c9287371db9d0d5b21f04489dee3616ebd1399e47d8fd559"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zuvosign/zuvosign-node/releases/download/v0.2.0/zuvosign-0.2.0-linux-arm64.tar.gz"
      sha256 "ac76ae553508fa704df7de9d70c2e4f19505d9e97d31e5f26bf61c257e914ef4"
    end
    on_intel do
      url "https://github.com/zuvosign/zuvosign-node/releases/download/v0.2.0/zuvosign-0.2.0-linux-x64.tar.gz"
      sha256 "1fb903507721f848b42306d1a5ed4ae8e3c32ebfbc25a464a86264069ad32991"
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
