class Runwork < Formula
  desc "CLI for Runwork - develop, preview, and deploy Runwork apps"
  homepage "https://www.runwork.ai"
  version "0.50.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.50.0/runwork-darwin-arm64.tar.gz"
      sha256 "e6a95ad46b8dffa938356a8b26872d3135399d0b77bf40644bf5e858e3da5300"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.50.0/runwork-darwin-x64.tar.gz"
      sha256 "b48b7c9e8c2fede88d5dd6c2c8799eb2e5a13a18d865c9898fe9c4ddf2511acb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.50.0/runwork-linux-arm64.tar.gz"
      sha256 "d0a491af4559db8760b6a59cc84127bcd0a724c223e6d493003231842c3d60de"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.50.0/runwork-linux-x64.tar.gz"
      sha256 "41bccb3d3b975ae13a8e1f29846c6ff15e5707bcc2440e7cc1d89dfbe1909d1f"
    end
  end

  def install
    bin.install Dir["runwork-*"].first => "runwork"
  end

  test do
    assert_match "runwork", shell_output("#{bin}/runwork --version")
  end
end
