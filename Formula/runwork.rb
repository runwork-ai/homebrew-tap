class Runwork < Formula
  desc "CLI for Runwork - develop, preview, and deploy Runwork apps"
  homepage "https://www.runwork.ai"
  version "0.44.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.44.0/runwork-darwin-arm64.tar.gz"
      sha256 "bd8c94caf79263bef00a07c361dab7c34dcda67c13d15a8fed290dc9fcb4417b"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.44.0/runwork-darwin-x64.tar.gz"
      sha256 "3ac6184e67b4a1a6a6cad6576e37e7ebcee7d78fbe30df51a8530bff7d3202a8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.44.0/runwork-linux-arm64.tar.gz"
      sha256 "a62572bb8330f2f1b60b2b64946370cb054169df6100526b54b2a00c29232a58"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.44.0/runwork-linux-x64.tar.gz"
      sha256 "4b978e6debee062e534d4bc7c66389cdff5ec6f8e17cd5ba6219dd64d1dc6b0a"
    end
  end

  def install
    bin.install Dir["runwork-*"].first => "runwork"
  end

  test do
    assert_match "runwork", shell_output("#{bin}/runwork --version")
  end
end
