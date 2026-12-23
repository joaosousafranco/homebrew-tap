# Cubo's Homebrew cask. For each release from main, the release workflow (.github/workflows/release.yml) fills in
# the version and the checksums, and pushes the result to the tap, joaosousafranco/homebrew-tap, as Casks/cubo.rb.
# Install: brew install --cask joaosousafranco/tap/cubo
#
# The URLs name the release's version, not the latest release, so each cask's checksums stay valid. The cask leaves
# the macOS quarantine attribute alone: the first start goes through Privacy & Security › Open Anyway (see caveats).
cask "cubo" do
  version "0.1.66"

  on_arm do
    sha256 "2618fe8d7f9c97c05ed5ef569c2a66f3a06e4ac3e851cda5d8752df13972f5e0"

    url "https://github.com/joaosousafranco/cubo/releases/download/v#{version}/Cubo-mac-arm64.dmg"
  end
  on_intel do
    sha256 "72d571a773bdb12aa3d53f7e9fde3a6c1a1c9fc355d5692dc5bfadd50940b1b9"

    url "https://github.com/joaosousafranco/cubo/releases/download/v#{version}/Cubo-mac-x64.dmg"
  end

  name "Cubo"
  desc "Office of AI coding agents"
  homepage "https://github.com/joaosousafranco/cubo"

  depends_on macos: :monterey

  app "Cubo.app"

  # The office's own data (~/.cubo) is the user's work: it stays, also after a zap.
  zap trash: [
    "~/Library/Application Support/Cubo",
    "~/Library/Logs/Cubo",
    "~/Library/Preferences/dev.cubo.app.plist",
    "~/Library/Saved Application State/dev.cubo.app.savedState",
  ]

  caveats <<~EOS
    Cubo is not signed with a paid Apple certificate, so macOS blocks its first start.
    Open Cubo once, then go to System Settings › Privacy & Security and click Open Anyway.
    Your office's data stays in ~/.cubo, also after `brew uninstall --zap --cask cubo`.
  EOS
end
