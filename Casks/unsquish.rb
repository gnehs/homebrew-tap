cask "unsquish" do
  version "0.3.0"
  sha256 "92cc9277e7cf70edf4a5c3a742071b0e34e7ba8b473878e710f45cd745255d3d"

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
