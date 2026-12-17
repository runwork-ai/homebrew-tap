cask "runwork-desktop" do
  version "0.37.1"

  if Hardware::CPU.arm?
    url "https://github.com/runwork-ai/desktop/releases/download/v0.37.1/Runwork_0.37.1_aarch64.dmg"
    sha256 "4c8705d6bb13ae5c729b201accc84846d9171c258e1fe2695b8f3c6a345dc8e6"
  else
    url "https://github.com/runwork-ai/desktop/releases/download/v0.37.1/Runwork_0.37.1_x64.dmg"
    sha256 "d5001419aa6bee80c7bd6e2ee3578a66b3abe4f4700ffff9cb262364a5cb4855"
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
