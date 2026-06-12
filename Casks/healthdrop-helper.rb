cask "healthdrop-helper" do
  version "1.2.0"
  sha256 "7ed5f6d08acd0e5be4a958aca8478dfbb14ce3e940400e9c7913d3c90803b151"

  url "https://github.com/keenranger/homebrew-tap/releases/download/healthdrop-helper-v#{version}/HealthDropHelper.dmg"
  name "HealthDrop Helper"
  desc "Mirrors the HealthDrop iCloud export to ~/.healthdrop for sandbox-safe reads"
  homepage "https://keenranger.github.io/healthdrop/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "HealthDropHelper.app"
  binary "#{appdir}/HealthDropHelper.app/Contents/MacOS/HealthDropHelper", target: "healthdrop"

  uninstall launchctl: "dev.keenranger.healthdrop.helper",
            trash:     "~/Library/LaunchAgents/dev.keenranger.healthdrop.helper.plist"

  zap trash: [
    "~/.healthdrop",
    "~/Library/Logs/HealthDropHelper",
  ]

  caveats <<~EOS
    Start the background mirror agent (a launchd user agent) with:
      healthdrop install

    Check or trigger a sync manually:
      healthdrop status
      healthdrop sync
  EOS
end
