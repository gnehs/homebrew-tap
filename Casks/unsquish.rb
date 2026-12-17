cask "unsquish" do
  version "0.1.0"
  sha256 "2bbc0f0e7ac2bd66eed64a04b52736fa5db8cbc25d61be7e4538be70b429df04"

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
