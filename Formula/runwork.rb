class Runwork < Formula
  desc "CLI for Runwork - develop, preview, and deploy Runwork apps"
  homepage "https://www.runwork.ai"
  version "0.42.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.42.0/runwork-darwin-arm64.tar.gz"
      sha256 "4c529cb94a49cbaf0288239d3ace0828c4bc25c37f216b2acbc410cf3b3da638"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.42.0/runwork-darwin-x64.tar.gz"
      sha256 "d777285ec96f46f418f346b022d750d00880845f4dd7f56bf9bae2aa20808cb2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.42.0/runwork-linux-arm64.tar.gz"
      sha256 "eddbd112372d9af6773ef78ed6923dd785558064288edca575ec6d3610ca2d20"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.42.0/runwork-linux-x64.tar.gz"
      sha256 "ac94540f47f2a761b2fa265f0510f73416d4440edac1bd5d328e24fcbebe0222"
    end
  end

  def install
    bin.install Dir["runwork-*"].first => "runwork"
  end

  test do
    assert_match "runwork", shell_output("#{bin}/runwork --version")
  end
end
