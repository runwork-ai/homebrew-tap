cask "runwork-desktop" do
  version "0.38.0"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.38.0/Runwork_0.38.0_aarch64.dmg"
    sha256 "a3a5557bf00bcfd02471f3e21985e140f469159d14e0f70690e41a77f9140856"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.38.0/Runwork_0.38.0_x64.dmg"
    sha256 "86f29d05578359e4a038e91a1a27b3bd69363f0ad329c6ee1e0a942fd4c55c75"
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
