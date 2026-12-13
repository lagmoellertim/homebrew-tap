cask "encore" do
  arch arm: "arm64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "955b98dd5641b6d03c31d1209d2b803d8e3e42284b2762a71852b992f02e0c94",
         intel: "c666a4dbb6a4debd99868f4dc6c23cd750cd8000f69052b3c8b5d14688947fe3"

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
