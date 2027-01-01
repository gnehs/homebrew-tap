cask "unsquish" do
  version "0.8.2"
  sha256 "3f7e3ea4420b3b10d8e0e0773a1e1603be170ff2ad01fe36aa0a929b5eb439e1"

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
