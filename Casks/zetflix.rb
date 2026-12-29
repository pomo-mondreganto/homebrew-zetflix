cask "zetflix" do
  version "1.1.4"
  sha256 "c95a67db3f84d6b1279434fc14c48ba880b44231fa10c8794491fecc3d8bec4c"

  url "https://github.com/pomo-mondreganto/zetflix-stremio/releases/download/v#{version}/Zetflix-#{version}.dmg"
  name "Zetflix"
  desc "Zetflix addon and menu-bar app for Stremio"
  homepage "https://github.com/pomo-mondreganto/zetflix-stremio"

  auto_updates true
  depends_on macos: :tahoe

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
