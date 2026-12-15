cask "patchbay" do
  version "0.2.6"
  sha256 "a238c3cbcf5d593420982a705619556372e716734c493269cb2f82c7e006560f"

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
