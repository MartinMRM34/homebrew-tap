cask "mac-vitals" do
  version "0.3.1"
  sha256 "1789661bea2fe054e0806119e655e9d63a93eec2cb059784806a1f4ee04aa2cb"

  url "https://github.com/MartinMRM34/mac-vitals/releases/download/v#{version}/MacVitals-#{version}.dmg"
  name "Mac Vitals"
  desc "CPU and memory gauge for the menu bar and a screen corner"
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
    For GPU temperature and fan speeds, also install macmon:
      brew install macmon
  EOS
end
