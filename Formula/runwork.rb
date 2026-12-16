class Runwork < Formula
  desc "CLI for Runwork - develop, preview, and deploy Runwork apps"
  homepage "https://www.runwork.ai"
  version "0.48.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.48.0/runwork-darwin-arm64.tar.gz"
      sha256 "93bc46eaad80bb7d618c35aaab522009d341016a29466e2082d7a91cbf53f470"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.48.0/runwork-darwin-x64.tar.gz"
      sha256 "61ddb58038cbc28180a19a55a5b8af687b8ce779b16a7da7ad05135f5318ee02"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.48.0/runwork-linux-arm64.tar.gz"
      sha256 "9b28e42e5310839622480e6aa8352ee8d00f69ad5fea24b2f95d537abaf586ae"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.48.0/runwork-linux-x64.tar.gz"
      sha256 "f26db6b475f8e0a367da51c592318c85ff9f81c2098abddd0d56125d0de8c5ed"
    end
  end

  def install
    bin.install Dir["runwork-*"].first => "runwork"
  end

  test do
    assert_match "runwork", shell_output("#{bin}/runwork --version")
  end
end
