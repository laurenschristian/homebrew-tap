cask "duskbar" do
  version "1.0.3"
  sha256 "19a4ad0e79cf70e8cc65d07fa014177070dd524f68bfb44a5db6ff0fb3095496"

  url "https://github.com/laurenschristian/duskbar/releases/download/v#{version}/DuskBar-v#{version}.dmg"
  name "DuskBar"
  desc "Warms the screen color with the real sun"
  homepage "https://github.com/laurenschristian/duskbar"

  depends_on macos: :ventura

  app "DuskBar.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/DuskBar.app"]
  end

  uninstall quit: "com.laurenschristian.duskbar"

  zap trash: "~/Library/Preferences/com.laurenschristian.duskbar.plist"
end
