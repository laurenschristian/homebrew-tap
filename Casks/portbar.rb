cask "portbar" do
  version "1.2.0"
  sha256 "f569e1a3b60189002524ae54936c100a1245bbf7b4711a4e77bc173d8162ce0e"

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
