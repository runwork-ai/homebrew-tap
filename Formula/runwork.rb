class Runwork < Formula
  desc "CLI for Runwork - develop, preview, and deploy Runwork apps"
  homepage "https://www.runwork.ai"
  version "0.45.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.45.0/runwork-darwin-arm64.tar.gz"
      sha256 "f6630f78c365925abe7694de763d7debab6fe5bc57e4c4e1ad4cf1cf0d8c717c"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.45.0/runwork-darwin-x64.tar.gz"
      sha256 "c118de846b7a0495cc27542d09acb9020305b2f0a47430602dc9d0cfed46e986"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.45.0/runwork-linux-arm64.tar.gz"
      sha256 "aacfa52752d3a1db6c9a15251fe3528072ebaa4271e2cc4169247a98e3177048"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.45.0/runwork-linux-x64.tar.gz"
      sha256 "f23a755a3347c7e2902c78fa0d0aa53c4620f780f8d48add881b8274bf8568ae"
    end
  end

  def install
    bin.install Dir["runwork-*"].first => "runwork"
  end

  test do
    assert_match "runwork", shell_output("#{bin}/runwork --version")
  end
end
