cask "patchbay" do
  version "0.2.9"
  sha256 "c8d56695e02c5bcaf90222204d5963b2fb1ce79311e1b73c97c99b26dea1fbb7"

  url "https://github.com/patchbay-build/patchbay-releases/releases/download/v#{version}/Patchbay_#{version}_aarch64.dmg"
  name "Patchbay"
  desc "Run Claude Code, Codex and Gemini CLI sessions as panes in one window"
  homepage "https://patchbay.build/"

  livecheck do
    url "https://github.com/patchbay-build/patchbay-releases/releases/latest/download/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Patchbay.app"

  zap trash: [
    "~/Library/Application Support/build.patchbay.desktop",
    "~/Library/Caches/build.patchbay.desktop",
    "~/Library/Logs/build.patchbay.desktop",
    "~/Library/Preferences/build.patchbay.desktop.plist",
    "~/Library/Saved Application State/build.patchbay.desktop.savedState",
    "~/Library/WebKit/build.patchbay.desktop",
  ]
end
