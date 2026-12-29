cask "zetflix" do
  version "1.1.2"
  sha256 "4cb98fba5b71fd33e61bb28729d1de1cfa1925e9584749cb8644af79a8077c7d"

  url "https://github.com/pomo-mondreganto/zetflix-stremio/releases/download/v#{version}/Zetflix-#{version}.dmg"
  name "Zetflix"
  desc "Zetflix addon and menu-bar app for Stremio"
  homepage "https://github.com/pomo-mondreganto/zetflix-stremio"

  auto_updates true
  depends_on macos: :ventura

  app "Zetflix.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "/Applications/Zetflix.app"],
        writable_paths: ["/Applications/Zetflix.app"]
  end

  uninstall launchctl: "org.zetflix.stremio",
            quit:      "org.zetflix.stremio.app"

  zap trash: [
    "~/Library/LaunchAgents/org.zetflix.stremio.plist",
    "~/Library/Logs/zetflix-stremio.log",
    "~/Library/Logs/zetflix-stremio.err.log",
    "~/Library/Preferences/org.zetflix.stremio.app.plist",
  ]
end
