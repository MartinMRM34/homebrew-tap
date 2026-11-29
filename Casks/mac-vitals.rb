cask "mac-vitals" do
  version "0.2.0"
  sha256 "cafe5bc33fddf9dbb21295f38572a4396754cea55d64318e7cc53920a8176289"

  url "https://github.com/MartinMRM34/mac-vitals/releases/download/v#{version}/MacVitals-#{version}.dmg"
  name "Mac Vitals"
  desc "Floating CPU, memory and temperature gauge for the menu bar"
  homepage "https://github.com/MartinMRM34/mac-vitals"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Mac Vitals.app"

  # Mac Vitals is free and not signed with a paid Apple Developer ID, so clear the
  # download quarantine; otherwise macOS asks for "Open Anyway" in Privacy & Security.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Mac Vitals.app"],
        writable_paths: ["{{appdir}}/Mac Vitals.app"]
  end

  uninstall quit: "io.github.martinmrm34.macvitals"

  zap trash: "~/Library/Preferences/io.github.martinmrm34.macvitals.plist"

  caveats <<~EOS
    For CPU and GPU temperatures in °C, also install macmon:
      brew install macmon
  EOS
end
