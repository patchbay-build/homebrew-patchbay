cask "patchbay" do
  version "0.2.8"
  sha256 "0ad31a7bb114d7bdda2ab986250155a3371aed202af653666e65fdba800f085e"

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
