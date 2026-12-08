class Runapi < Formula
  desc "RunAPI command-line client"
  homepage "https://runapi.ai"
  version "0.19.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runapi-ai/cli/releases/download/v0.19.0/runapi_0.19.0_Darwin_arm64.tar.gz"
      sha256 "cdedbc3ec98ee703b09d74c87656ffe61528bf1fe5bb38a84efdb2fd5b678761"
    else
      url "https://github.com/runapi-ai/cli/releases/download/v0.19.0/runapi_0.19.0_Darwin_x86_64.tar.gz"
      sha256 "b8c142727790c298192b41a5e851686b308305852721071525cab536ca2650c8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runapi-ai/cli/releases/download/v0.19.0/runapi_0.19.0_Linux_arm64.tar.gz"
      sha256 "7d1e67096dcc06332cb6e5464e5fd655c39864df2f4a7d6c643ddd88f7cfb9cb"
    else
      url "https://github.com/runapi-ai/cli/releases/download/v0.19.0/runapi_0.19.0_Linux_x86_64.tar.gz"
      sha256 "2804b7a23af1cbc304ef726082631a13905e7dd95aa0afac9f1147b662b07501"
    end
  end

  def install
    bin.install "runapi"
  end

  test do
    assert_match "\"version\":\"0.19.0\"", shell_output("#{bin}/runapi version")
  end
end
