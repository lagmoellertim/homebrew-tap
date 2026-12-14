cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "679b12e9d84e612b21c2302c4cc1167e68404d176fa49f314d45f3b13f03bf71",
         intel: "57760aba480ff0d082d1aadd5d8af6ca5d663c18991cc888760d4eae42e6ae5e"

  url "https://github.com/lagmoellertim/encore/releases/download/v#{version}/encore-#{version}-macos-#{arch}.dmg"
  name "Encore"
  desc "Karaoke game for singing with friends"
  homepage "https://github.com/lagmoellertim/encore"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Encore.app"

  # Encore isn't notarised, so macOS would block the first launch of a downloaded copy.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Encore.app"],
        writable_paths: ["{{appdir}}/Encore.app"]
  end

  # Songs and library folders (~/Music/Encore by default) are left alone.
  zap trash: [
    "~/Library/Application Support/de.lagmoellertim.encore",
    "~/Library/Caches/de.lagmoellertim.encore",
    "~/Library/Logs/de.lagmoellertim.encore",
    "~/Library/Preferences/de.lagmoellertim.encore.plist",
    "~/Library/Saved Application State/de.lagmoellertim.encore.savedState",
    "~/Library/WebKit/de.lagmoellertim.encore",
  ]
end
