cask "runwork-desktop" do
  version "0.36.3"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.3/Runwork_0.36.3_aarch64.dmg"
    sha256 "fad66daa1cf7684de895ff1b4c6a4def458010c52cdcac8fc5e98ee8f96c7931"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.36.3/Runwork_0.36.3_x64.dmg"
    sha256 "f212fc7b5efc681b803782d5185ce114574b718769bae6c862bec54953e69eef"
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
