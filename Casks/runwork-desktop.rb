cask "runwork-desktop" do
  version "0.37.2"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.37.2/Runwork_0.37.2_aarch64.dmg"
    sha256 "cdf0565bbba4c10797768025c2ed1baf74f19efbb433d575032c3bf145040acd"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.37.2/Runwork_0.37.2_x64.dmg"
    sha256 "d45745f3ae0de499fdb54f9bc9736e85cece3130a74bef3ff686ddf3a38e1e90"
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
