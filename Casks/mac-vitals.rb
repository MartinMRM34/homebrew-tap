cask "mac-vitals" do
  version "0.2.2"
  sha256 "be5fc9ea05e98f7f6c823252263d6ba52a310b69e697b6b2f5a0d195dc595ab9"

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
