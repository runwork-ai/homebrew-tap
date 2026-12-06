cask "runwork-desktop" do
  version "0.36.7"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.7/Runwork_0.36.7_aarch64.dmg"
    sha256 "7d99ea01f12e168eb2c6e3bbefd329c305a52aa6e279c62f9493c6615c0f2b09"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.7/Runwork_0.36.7_x64.dmg"
    sha256 "ec11c091a0d9d6184a8beae4e8434a1dc149bf802fbb459dcde47e1c519cdb35"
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
