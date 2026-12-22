class Runwork < Formula
  desc "CLI for Runwork - develop, preview, and deploy Runwork apps"
  homepage "https://www.runwork.ai"
  version "0.52.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.52.0/runwork-darwin-arm64.tar.gz"
      sha256 "69f72702588f57ab37ba75dd6f03b9df30d3aee6244650d986c0047ea7677b3c"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.52.0/runwork-darwin-x64.tar.gz"
      sha256 "39ef7571d3029be956c7f5d0385de9d5437cc14bda493683e9c3ccb993cbc3a2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.52.0/runwork-linux-arm64.tar.gz"
      sha256 "274a6ee17e8dc7c08cd155ebc72850919062ce1f04083c8ed4afe4dffde86a15"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.52.0/runwork-linux-x64.tar.gz"
      sha256 "7048a13717a45617517b9c7f9b09f017faae0cc65d8803be9d00302b55eae067"
    end
  end

  def install
    bin.install Dir["runwork-*"].first => "runwork"
  end

  test do
    assert_match "runwork", shell_output("#{bin}/runwork --version")
  end
end
