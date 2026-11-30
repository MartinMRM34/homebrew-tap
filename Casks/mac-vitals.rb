cask "mac-vitals" do
  version "0.3.0"
  sha256 "0accf50050022d641f0dc25617ef3c4058ff2605fca3e80477503c6075db9f5d"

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
    For GPU temperature and fan speeds, also install macmon:
      brew install macmon
  EOS
end
