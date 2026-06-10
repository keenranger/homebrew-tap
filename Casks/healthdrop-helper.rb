cask "healthdrop-helper" do
  version "1.1.1"
  sha256 "b3787c062a5a7cc52a5a3b7b306caf8e7b12a89dd5534efddf68c3a03d6f88ae"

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
