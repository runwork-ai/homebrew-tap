cask "runwork-desktop" do
  version "0.39.2"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.39.2/Runwork_0.39.2_aarch64.dmg"
    sha256 "57f4fa7af36e82c852d0334bc270cde38c305e2368e0aad4b4f8503d77767b8b"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.39.2/Runwork_0.39.2_x64.dmg"
    sha256 "43ddb15b99b010959caf89d23c93fc14e919b19ed24cca86cbb41290fe88229d"
  end

  name "Runwork"
  desc "Desktop companion for Runwork, the AI-powered development platform"
  homepage "https://www.runwork.ai"

  app "Runwork.app"

  zap trash: [
    "~/Library/Application Support/ai.runwork.desktop",
    "~/Library/Caches/ai.runwork.desktop",
    "~/Library/Preferences/ai.runwork.desktop.plist",
  ]
end
