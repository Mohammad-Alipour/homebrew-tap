cask "kimia" do
  arch arm: "arm64", intel: "x64"

  version "0.3.1"
  sha256 arm:   "c1bb60e93105b36dcfff62d1633878c1a6c374329fba01bc2bf5097e22b3d6a3",
         intel: "76e5ed1292dc9e75a73f5341ba4646b017c73a8a59f10620b80994096aeb9656"

  url "https://github.com/Mohammad-Alipour/kimia/releases/download/v#{version}/Kimia-#{version}-#{arch}.dmg"
  name "Kimia"
  desc "Personal AI workspace powered by Kimi Code (unofficial)"
  homepage "https://github.com/Mohammad-Alipour/kimia"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Kimia.app"

  zap trash: [
    "~/Library/Application Support/KimiBot",
    "~/Library/Caches/ai.kimibot.desktop",
    "~/Library/Preferences/ai.kimibot.desktop.plist",
  ]

  caveats <<~EOS
    Kimia is an independent, unofficial application (not endorsed by Moonshot AI).
    Builds are Ad-hoc signed without a paid Apple Developer ID. If macOS blocks first
    launch of a freshly downloaded DMG install, use System Settings -> Privacy & Security -> Open Anyway
    after verifying the release SHA-256 checksum and Kimia's signed release manifest.
    Never disable Gatekeeper. Homebrew manages updates for this installation:
      brew upgrade --cask mohammad-alipour/tap/kimia
  EOS
end
