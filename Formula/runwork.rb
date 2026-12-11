class Runwork < Formula
  desc "CLI for Runwork - develop, preview, and deploy Runwork apps"
  homepage "https://www.runwork.ai"
  version "0.47.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.47.0/runwork-darwin-arm64.tar.gz"
      sha256 "24ddc04c50c67a567af61b083c305587039880521ba03de72e3fdad2f43ab0c5"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.47.0/runwork-darwin-x64.tar.gz"
      sha256 "e4e0d4b3495b8f483ee4185eb753033345cb6dd92dc5f8fb9ac8eb8ff06eb5d1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.47.0/runwork-linux-arm64.tar.gz"
      sha256 "a48d1c06981564f95d4dac158c78fa853bf7b0d3e9002cb0a4c238d0a9bc0965"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.47.0/runwork-linux-x64.tar.gz"
      sha256 "0569e5ad71fa59eeaa0c95c0a448b2ce141b6d4512f1d21ba6437603a6a52a2c"
    end
  end

  def install
    bin.install Dir["runwork-*"].first => "runwork"
  end

  test do
    assert_match "runwork", shell_output("#{bin}/runwork --version")
  end
end
