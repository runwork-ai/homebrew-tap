class Runwork < Formula
  desc "CLI for Runwork - develop, preview, and deploy Runwork apps"
  homepage "https://www.runwork.ai"
  version "0.49.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.49.0/runwork-darwin-arm64.tar.gz"
      sha256 "5fa2ee425dd6a43e405b0d1786c54bf4015258c23c304d8cf913d3d5378ee1be"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.49.0/runwork-darwin-x64.tar.gz"
      sha256 "787f544f0c4eff96a01a3812e9c951a054f114f933db961d0f70927b8d078045"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.49.0/runwork-linux-arm64.tar.gz"
      sha256 "d9886e0732e2305f78cfbf51ac5390c62cb7ead0894ef934188b2aea43acd272"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.49.0/runwork-linux-x64.tar.gz"
      sha256 "371957af3bd4e2b4a59a2ff4a54af687455c6960ab7af4aa52a8641cafa37f53"
    end
  end

  def install
    bin.install Dir["runwork-*"].first => "runwork"
  end

  test do
    assert_match "runwork", shell_output("#{bin}/runwork --version")
  end
end
