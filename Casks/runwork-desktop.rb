cask "runwork-desktop" do
  version "0.36.6"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.6/Runwork_0.36.6_aarch64.dmg"
    sha256 "e66fb84ecd1e8d5771ee3e07dc54b4d04da93bb126606057976bb3911852c472"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.6/Runwork_0.36.6_x64.dmg"
    sha256 "961635ac75a49128aee692da79955842b684008649ef8d077e398385333d6ada"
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
