cask "runwork-desktop" do
  version "0.36.2"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.2/Runwork_0.36.2_aarch64.dmg"
    sha256 "b1c1ef5bd90c461f38c45c1696a1376232564493a2687e5cfae2f9ea81953145"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.2/Runwork_0.36.2_x64.dmg"
    sha256 "c92da576f471b4796503e19ea5e11d0e56cee4b566493c2060460815e11d07fb"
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
