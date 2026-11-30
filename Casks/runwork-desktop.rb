cask "runwork-desktop" do
  version "0.36.1"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.1/Runwork_0.36.1_aarch64.dmg"
    sha256 "a92c94050a883664ae603cd710c1dee69bd8f59553092d4e254b8717f50ad51d"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.1/Runwork_0.36.1_x64.dmg"
    sha256 "724040e8a45add0cd7bd5c9e92903868df9605c7abf8e165bfcd296e8ca30eea"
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
