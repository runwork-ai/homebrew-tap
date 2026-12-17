class Runwork < Formula
  desc "CLI for Runwork - develop, preview, and deploy Runwork apps"
  homepage "https://www.runwork.ai"
  version "0.51.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.51.0/runwork-darwin-arm64.tar.gz"
      sha256 "4dd3200fc924ec12454c575086825c8f77253caac79c4e29c08df9c47c337401"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.51.0/runwork-darwin-x64.tar.gz"
      sha256 "9510f2fabcd0995af496fd3f30d1274f63b277ea5242ae1a0c5fa9c985479019"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.51.0/runwork-linux-arm64.tar.gz"
      sha256 "c35cec0986d668cbcd7cdb77785ef818dfce437dcf13ada1b010fe79715d931a"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.51.0/runwork-linux-x64.tar.gz"
      sha256 "d2705102ee632c8173fc56251407153057a7f769eb9059f65a7875154240dd2f"
    end
  end

  def install
    bin.install Dir["runwork-*"].first => "runwork"
  end

  test do
    assert_match "runwork", shell_output("#{bin}/runwork --version")
  end
end
