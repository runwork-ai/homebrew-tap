cask "runwork-desktop" do
  version "0.37.3"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.37.3/Runwork_0.37.3_aarch64.dmg"
    sha256 "9e0a9ceab6de3739095eab1126ae5601e1d28eaf22d1f70b6b76c7f45638b010"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.37.3/Runwork_0.37.3_x64.dmg"
    sha256 "9b1e5cda77145fe4ac38d2f8c37aac77ac65380ada93cd6f36964c4afe0be9f1"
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
