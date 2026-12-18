cask "unsquish" do
  version "0.4.0"
  sha256 "e7a5fc360d467f98885fea22872c864ae5ebbc5042810ec1febd1e31ad0a30a4"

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
