cask "runwork-desktop" do
  version "0.36.4"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.4/Runwork_0.36.4_aarch64.dmg"
    sha256 "cea26435c4f7855f1581688b82910eecf05ca0a7a7b2e0ec16f15966ecb1bee5"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.4/Runwork_0.36.4_x64.dmg"
    sha256 "48887f84ea4204f731e5e91587833bec10d75931fc9fb677b54717dbf788c102"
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
