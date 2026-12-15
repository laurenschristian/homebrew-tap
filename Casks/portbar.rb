cask "portbar" do
  version "1.3.0"
  sha256 "5bf9284fe97f2dc8d5ee5d3a2782321c2e9310b316bd80c1ad8e024a71d8f70a"

  url "https://github.com/laurenschristian/portbar/releases/download/v#{version}/PortBar-v#{version}.dmg"
  name "PortBar"
  desc "Shows which dev servers hold which ports, and stops them"
  homepage "https://github.com/laurenschristian/portbar"

  depends_on macos: :ventura

  app "PortBar.app"
  binary "#{appdir}/PortBar.app/Contents/MacOS/PortBar", target: "portbar"

  uninstall quit: "com.laurenschristian.portbar"

  zap trash: [
    "~/Library/Preferences/com.laurenschristian.portbar.plist",
    "~/Library/Logs/PortBar",
  ]

  caveats <<~EOS
    PortBar is not notarized. Before the first launch, run:
      xattr -dr com.apple.quarantine /Applications/PortBar.app
  EOS
end
