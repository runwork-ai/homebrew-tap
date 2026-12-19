cask "runwork-desktop" do
  version "0.37.4"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.37.4/Runwork_0.37.4_aarch64.dmg"
    sha256 "32f02378c0c235899986b6a2aee9cf00c3a78d45c7968b021d6efa1a0998789e"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.37.4/Runwork_0.37.4_x64.dmg"
    sha256 "8c74132572c328d221f4dc3425c7cea07bf57638d878ff10ea11e570f39afc05"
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
