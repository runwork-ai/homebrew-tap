cask "runwork-desktop" do
  version "0.39.0"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.39.0/Runwork_0.39.0_aarch64.dmg"
    sha256 "daaa2498acbafb480f26dba2f679a576d5e69ce582f29f0e616f95d43d3a6a31"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.39.0/Runwork_0.39.0_x64.dmg"
    sha256 "bea307239b3f9477011900d10b01a20bafdb2715ce34f7be66b516bb5f143cd9"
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
