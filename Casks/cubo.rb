# Cubo's Homebrew cask. For each release from main, the release workflow (.github/workflows/release.yml) fills in
# the version and the checksums, and pushes the result to the tap, joaosousafranco/homebrew-tap, as Casks/cubo.rb.
# Install: brew install --cask joaosousafranco/tap/cubo
#
# The URLs name the release's version, not the latest release, so each cask's checksums stay valid. The cask leaves
# the macOS quarantine attribute alone: the first start goes through Privacy & Security › Open Anyway (see caveats).
cask "cubo" do
  version "0.1.140"

  on_arm do
    sha256 "8ec02a1e2ca81ab0b25f84ccdbdd9d84c0b5a38bbbd11384b02052617307ee7f"

    url "https://github.com/joaosousafranco/cubo/releases/download/v#{version}/Cubo-mac-arm64.dmg"
  end
  on_intel do
    sha256 "6cf5c07f71e7bd75c54c0e4bb93051015029851be23b3d173e48e795c751b66e"

    url "https://github.com/joaosousafranco/cubo/releases/download/v#{version}/Cubo-mac-x64.dmg"
  end

  name "Cubo"
  desc "Office of AI agents for any kind of work"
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
