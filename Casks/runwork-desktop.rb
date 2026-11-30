cask "runwork-desktop" do
  version "0.36.0"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.0/Runwork_0.36.0_aarch64.dmg"
    sha256 "45f0b7c9ef9ff12faf41db0d4ef65f2b607ea435c5cab5fa5f4254cbf0172da1"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.0/Runwork_0.36.0_x64.dmg"
    sha256 "5b0e280ee276dcbc6849be9c53c983b854953f66f8fd6460418fa398cfbbcaad"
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
