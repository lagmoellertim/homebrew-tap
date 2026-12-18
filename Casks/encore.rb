cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "2f1f9ef7c7d236e78c458672b9fbe97b729206732f9a0c6d8d388bb085ec4df7",
         intel: "ed9a92bbebb41235f2fbebdcb3a7e42a4c5d186166358703c74417411dfe5155"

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
