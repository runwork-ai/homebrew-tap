class Runwork < Formula
  desc "CLI for Runwork - develop, preview, and deploy Runwork apps"
  homepage "https://www.runwork.ai"
  version "0.40.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.40.0/runwork-darwin-arm64.tar.gz"
      sha256 "05ef8046a22fdef861cbb1354eeeabbc8cf58a5b51bfc01b846d224522dc2554"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.40.0/runwork-darwin-x64.tar.gz"
      sha256 "561cf213d6a78cdc7470a739f0ff9afe5a5dddf478543e46fb6792e78d97057f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwork-ai/cli/releases/download/v0.40.0/runwork-linux-arm64.tar.gz"
      sha256 "9fdacdd9181431f528d8056bac3a663b5a4d4f704817add1fe689250810de5d8"
    else
      url "https://github.com/runwork-ai/cli/releases/download/v0.40.0/runwork-linux-x64.tar.gz"
      sha256 "72721890db36c041617398252a2859917e124efbb8626fe190b60fbf947496cf"
    end
  end

  def install
    bin.install Dir["runwork-*"].first => "runwork"
  end

  test do
    assert_match "runwork", shell_output("#{bin}/runwork --version")
  end
end
