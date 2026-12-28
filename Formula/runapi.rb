class Runapi < Formula
  desc "RunAPI command-line client"
  homepage "https://runapi.ai"
  version "0.20.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runapi-ai/cli/releases/download/v0.20.1/runapi_0.20.1_Darwin_arm64.tar.gz"
      sha256 "a9a95221dbb11a3cc1896639b61b5ca3ad1ac0b326cc0c734e6a742db7173cc5"
    else
      url "https://github.com/runapi-ai/cli/releases/download/v0.20.1/runapi_0.20.1_Darwin_x86_64.tar.gz"
      sha256 "1bf96d4d6a2ee0db0428d4cb3452e0e868281fa6cbcaa440786a8eb980781c4b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runapi-ai/cli/releases/download/v0.20.1/runapi_0.20.1_Linux_arm64.tar.gz"
      sha256 "02494e8de152cdb94beac946eb7241e4c278a9ab42c581eb3684d98f34f9fe62"
    else
      url "https://github.com/runapi-ai/cli/releases/download/v0.20.1/runapi_0.20.1_Linux_x86_64.tar.gz"
      sha256 "84108c49a72169525192317806cfd01a0951f6a420c08e8cf0212f5c82929318"
    end
  end

  def install
    bin.install "runapi"
  end

  test do
    assert_match "\"version\":\"0.20.1\"", shell_output("#{bin}/runapi version")
  end
end
