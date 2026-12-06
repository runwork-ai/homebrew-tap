cask "runwork-desktop" do
  version "0.36.5"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.5/Runwork_0.36.5_aarch64.dmg"
    sha256 "1ee57e344593327e00d26b4b863e9ecee960565f5c59c81d759a2b8b7136bd67"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.5/Runwork_0.36.5_x64.dmg"
    sha256 "a14e7742ce68b2db5008fb6e84d3b7c8f388da42d4c39a0156a95dda61b7cf6c"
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
