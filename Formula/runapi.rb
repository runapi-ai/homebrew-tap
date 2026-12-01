class Runapi < Formula
  desc "RunAPI command-line client"
  homepage "https://runapi.ai"
  version "0.18.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runapi-ai/cli/releases/download/v0.18.0/runapi_0.18.0_Darwin_arm64.tar.gz"
      sha256 "50a70ef7065c3f977bba2fa0fa994230ffbd2e52363bbc4ca3a71621f3c3a627"
    else
      url "https://github.com/runapi-ai/cli/releases/download/v0.18.0/runapi_0.18.0_Darwin_x86_64.tar.gz"
      sha256 "be2b4075b1944f0a0dbfaf7670fb5c84996d542806e00f7410da881ea8b69fa6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runapi-ai/cli/releases/download/v0.18.0/runapi_0.18.0_Linux_arm64.tar.gz"
      sha256 "21126bb96389303a37d28f9c56138d2e42810d3769cefb45e9b21aa5762cff8d"
    else
      url "https://github.com/runapi-ai/cli/releases/download/v0.18.0/runapi_0.18.0_Linux_x86_64.tar.gz"
      sha256 "0ef03f86f9fb75c428e0abf72f94fe64642f5d63c72222eeaed241453b519a49"
    end
  end

  def install
    bin.install "runapi"
  end

  test do
    assert_match "\"version\":\"0.18.0\"", shell_output("#{bin}/runapi version")
  end
end
