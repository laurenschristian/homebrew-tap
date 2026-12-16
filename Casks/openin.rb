cask "openin" do
  version "1.6.0"
  sha256 "585c95bdd61d5755e326d54bd2f4516e2701d3440ba895c8e7042417ca50fd05"

  url "https://github.com/laurenschristian/OpenInApp/releases/download/v#{version}/OpenIn-v#{version}.dmg"
  name "OpenIn"
  desc "Fast, native macOS URL router and browser picker"
  homepage "https://github.com/laurenschristian/OpenInApp"

  app "OpenIn.app"

  # Ad-hoc signed: macOS 27 moves a quarantined copy to the Trash on first launch.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/OpenIn.app"]
  end

  zap trash: [
    "~/.config/openin",
  ]
end
