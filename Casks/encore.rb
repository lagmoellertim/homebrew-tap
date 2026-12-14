cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.3.2"
  sha256 arm:   "03d96ef6921452bd103f26beca9e81aa4eb3def741d6cb89bb4177770f88ca61",
         intel: "8e3e98afc5c16b3b99443d3602355da402d74c54a49e4330d24459fef34fb365"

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
