cask "runwork-desktop" do
  version "0.39.1"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.39.1/Runwork_0.39.1_aarch64.dmg"
    sha256 "513a04cce6d6ff4e926dfd86c48f6b6045a9e9a9ff37e95084323528328a2b23"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.39.1/Runwork_0.39.1_x64.dmg"
    sha256 "9c64a916d06603a4bbfe732baaca1130587ea81d9fdaa32e1c0a81e84758d9b5"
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
