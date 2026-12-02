class Cifp < Formula
  desc "Command-line client for Proxies.ai Hyperproxies"
  homepage "https://proxies.ai"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Proxies-ai/cli/releases/download/v0.1.0/cifp_0.1.0_darwin_arm64.tar.gz"
      sha256 "7a4ef556c61cf50fac48716f06a861b188f662b50a6557468ed39627625fd381"
    end
    on_intel do
      url "https://github.com/Proxies-ai/cli/releases/download/v0.1.0/cifp_0.1.0_darwin_amd64.tar.gz"
      sha256 "74bef9318427e28eb71ee4d1df3b9fc2924021e18a725a1027138b6715b6c4e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Proxies-ai/cli/releases/download/v0.1.0/cifp_0.1.0_linux_arm64.tar.gz"
      sha256 "3ea440a96a0e8ebb7c948cf8915763ebfd549590acbfcf439cd50dc87def6311"
    end
    on_intel do
      url "https://github.com/Proxies-ai/cli/releases/download/v0.1.0/cifp_0.1.0_linux_amd64.tar.gz"
      sha256 "3b2edd7ebb824d92787ea74461d1932b828eccdfceca781a10cea229fa0d06dd"
    end
  end

  def install
    bin.install "cifp"
    pkgshare.install "LICENSE", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cifp --version")
    assert_match "login", shell_output("#{bin}/cifp --help")
  end
end
