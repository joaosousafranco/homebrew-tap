# Cubo's Homebrew cask. For each release from main, the release workflow (.github/workflows/release.yml) fills in
# the version and the checksums, and pushes the result to the tap, joaosousafranco/homebrew-tap, as Casks/cubo.rb.
# Install: brew install --cask joaosousafranco/tap/cubo
#
# The URLs name the release's version, not the latest release, so each cask's checksums stay valid. The cask leaves
# the macOS quarantine attribute alone: the first start goes through Privacy & Security › Open Anyway (see caveats).
cask "cubo" do
  version "0.1.227"

  on_arm do
    sha256 "93ba554efb401b9cfa9bf5ced08d825eafc9205854ec6525ddd813bcba8d3f82"

    url "https://github.com/joaosousafranco/cubo/releases/download/v#{version}/Cubo-mac-arm64.dmg"
  end
  on_intel do
    sha256 "c8dab4eaad11a72c51e40f7386711150e33243f84a1b3f3e13057e5e231a19d3"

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
