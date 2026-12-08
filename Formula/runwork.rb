class Runwork < Formula
  desc "CLI for Runwork - develop, preview, and deploy Runwork apps"
  homepage "https://www.runwork.ai"
  version "0.46.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.46.0/runwork-darwin-arm64.tar.gz"
      sha256 "3fb493d5af7c0ddfd1681d9a1277316cd99d3e841716b7e53ddfb85605eeb297"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.46.0/runwork-darwin-x64.tar.gz"
      sha256 "7cfe889280abe803dac82b198f52c5da8511b61ebbb70a17cb6332285761ed1d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.46.0/runwork-linux-arm64.tar.gz"
      sha256 "f044cc41a94990c533f5e6e9a9c567c078ab5ce6998e4b89d6e845f47022e14a"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.46.0/runwork-linux-x64.tar.gz"
      sha256 "87617f12a30e42165dae83804b311a3d6ef8156076eb5fe90d956bdd6c8ef71f"
    end
  end

  def install
    bin.install Dir["runwork-*"].first => "runwork"
  end

  test do
    assert_match "runwork", shell_output("#{bin}/runwork --version")
  end
end
