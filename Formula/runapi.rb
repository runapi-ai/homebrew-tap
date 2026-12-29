class Runapi < Formula
  desc "RunAPI command-line client"
  homepage "https://runapi.ai"
  version "0.21.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runapi-ai/cli/releases/download/v0.21.0/runapi_0.21.0_Darwin_arm64.tar.gz"
      sha256 "46f657b8efe215b4cd0d0ea03f1dbc95964f86dba2478481e92009d5c9deec54"
    else
      url "https://github.com/runapi-ai/cli/releases/download/v0.21.0/runapi_0.21.0_Darwin_x86_64.tar.gz"
      sha256 "1f691c5851f6594bf1150562cbb79259dc33760ca7dda779cae3cc78a33f0e52"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runapi-ai/cli/releases/download/v0.21.0/runapi_0.21.0_Linux_arm64.tar.gz"
      sha256 "18948644a5f7e27121ce88a6b8fad1942043d1330faf25dd03dfd41350a86a4a"
    else
      url "https://github.com/runapi-ai/cli/releases/download/v0.21.0/runapi_0.21.0_Linux_x86_64.tar.gz"
      sha256 "fcb675a834f93ad9189573a2c965047c47a08140461c8adc16505ea906a74810"
    end
  end

  def install
    bin.install "runapi"
  end

  test do
    assert_match "\"version\":\"0.21.0\"", shell_output("#{bin}/runapi version")
  end
end
