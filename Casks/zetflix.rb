cask "zetflix" do
  version "1.1.0"
  sha256 "b66aa7fbf930b35070b87530555705bb4f4cb6f709212f4ee540a5284954743f"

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
