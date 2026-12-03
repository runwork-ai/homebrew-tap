class Runwork < Formula
  desc "CLI for Runwork - develop, preview, and deploy Runwork apps"
  homepage "https://www.runwork.ai"
  version "0.41.1"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.41.1/runwork-darwin-arm64.tar.gz"
      sha256 "bb489580daf617b8636a97cc8db92598cf9ea84217f68043dea66ccf89647c7e"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.41.1/runwork-darwin-x64.tar.gz"
      sha256 "91416cce5582b508dfd72b5001400d82e75b7742e3366ff918d2ab026e77e6a0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.41.1/runwork-linux-arm64.tar.gz"
      sha256 "42a14b4175a9b89a053c1086d60d6b08a6e9b82ac17a111b6da571d73f4a4877"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.41.1/runwork-linux-x64.tar.gz"
      sha256 "da45de6959c8918c322cde7749fe4266702184d2388ae17b98a73b31f61ed52d"
    end
  end

  def install
    bin.install Dir["runwork-*"].first => "runwork"
  end

  test do
    assert_match "runwork", shell_output("#{bin}/runwork --version")
  end
end
