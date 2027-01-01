cask "unsquish" do
  version "0.8.0"
  sha256 "0ad164bf20ab55cecef5f9e19af633c1fb48382db0fc6ccd24811327a62213fb"

  url "https://github.com/gnehs/Unsquish/releases/download/#{version}/Unsquish_#{version}.dmg"
  name "Unsquish"
  desc "Upscale videos and images with RelayVSR"
  homepage "https://github.com/gnehs/Unsquish"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: "ffmpeg"
  depends_on macos: :tahoe

  app "Unsquish.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Unsquish.app"],
        must_succeed: false
  end
end
