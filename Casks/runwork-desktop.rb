cask "runwork-desktop" do
  version "0.37.0"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.37.0/Runwork_0.37.0_aarch64.dmg"
    sha256 "35039b4026698b05ad8bd494555ea6e4a2d7ef90128c990453c348da188e6847"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.37.0/Runwork_0.37.0_x64.dmg"
    sha256 "058bc72f05da55e68f7261e1704b0175bbfb1410721002286910d306deae19b6"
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
