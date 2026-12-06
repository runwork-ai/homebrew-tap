class Runwork < Formula
  desc "CLI for Runwork - develop, preview, and deploy Runwork apps"
  homepage "https://www.runwork.ai"
  version "0.43.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.43.0/runwork-darwin-arm64.tar.gz"
      sha256 "88afb4ddfaf6ff1cb491ba4e14e27541c38ad0625df7b8615ddf9656e38379f3"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.43.0/runwork-darwin-x64.tar.gz"
      sha256 "06b68d7c9b93d97991a0b2429d95baadf889f049af0fb221dea00483e67b2795"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.43.0/runwork-linux-arm64.tar.gz"
      sha256 "c93505f569ed442134813db0be83afe9dfc8e69918e2cac02d1b9fd3f4f3defa"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.43.0/runwork-linux-x64.tar.gz"
      sha256 "96098a10a23e891802b5492ae7dbd3c32380a38aafae21de554dec011a28465b"
    end
  end

  def install
    bin.install Dir["runwork-*"].first => "runwork"
  end

  test do
    assert_match "runwork", shell_output("#{bin}/runwork --version")
  end
end
