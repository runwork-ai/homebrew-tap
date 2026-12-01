class Runwork < Formula
  desc "CLI for Runwork - develop, preview, and deploy Runwork apps"
  homepage "https://www.runwork.ai"
  version "0.41.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.41.0/runwork-darwin-arm64.tar.gz"
      sha256 "153af31c647454b524c668f2f742e16e0ac5eac37d82459740be5d2e9d551f41"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.41.0/runwork-darwin-x64.tar.gz"
      sha256 "6f9e1e75217277ad6ccdcd458da525692148b99d56153d44f1b2b19edd2ae3a6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.41.0/runwork-linux-arm64.tar.gz"
      sha256 "dabe4b746f29d71bd6a9698860e4d00c8507f49d2606900ad1e7fc7de31abb29"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.41.0/runwork-linux-x64.tar.gz"
      sha256 "aef2f0f9082d71b020942f5e50a7103648b65fddc90bc65068f3c65cee8445e7"
    end
  end

  def install
    bin.install Dir["runwork-*"].first => "runwork"
  end

  test do
    assert_match "runwork", shell_output("#{bin}/runwork --version")
  end
end
