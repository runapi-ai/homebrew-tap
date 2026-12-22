class Runapi < Formula
  desc "RunAPI command-line client"
  homepage "https://runapi.ai"
  version "0.20.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runapi-ai/cli/releases/download/v0.20.0/runapi_0.20.0_Darwin_arm64.tar.gz"
      sha256 "ff973228077349fc62b54098af6b5a0220fe923999bd9286e2f84199b483c53b"
    else
      url "https://github.com/runapi-ai/cli/releases/download/v0.20.0/runapi_0.20.0_Darwin_x86_64.tar.gz"
      sha256 "21e18f2eb0a9d6fed92fbfc159f9ef9c07e94a6cffaf45b2cf8957aa9fd8f61d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runapi-ai/cli/releases/download/v0.20.0/runapi_0.20.0_Linux_arm64.tar.gz"
      sha256 "2580effc75e26cc13e34f828afa94fd3e6abb229493bbb1cb803d7a37d909152"
    else
      url "https://github.com/runapi-ai/cli/releases/download/v0.20.0/runapi_0.20.0_Linux_x86_64.tar.gz"
      sha256 "ace6ac090574eff21812a185d62ead96ec42b3069b51f43ae4abc0efd7bc45de"
    end
  end

  def install
    bin.install "runapi"
  end

  test do
    assert_match "\"version\":\"0.20.0\"", shell_output("#{bin}/runapi version")
  end
end
