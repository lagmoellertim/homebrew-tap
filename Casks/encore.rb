cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "14b2321335d717e2c93f591c8cea97da161919207dd510e3e17799e5db32e7ca",
         intel: "1fd3270ff1a0915822e14061fd30c92417880714e4078689ea07880911906108"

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
