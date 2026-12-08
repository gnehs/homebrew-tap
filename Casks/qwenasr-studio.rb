cask "qwenasr-studio" do
  version "0.1.16"
  sha256 "7b51eacbf2c12c997cb8749ae4700b13e6b07d314a905701f891c4a74fd9e6a2"

  url "https://github.com/gnehs/QwenASR-tauri/releases/download/#{version}/QwenASR.Studio_#{version}_aarch64.dmg"
  name "QwenASR Studio"
  desc "Local speech-to-text desktop app powered by Qwen3-ASR"
  homepage "https://github.com/gnehs/QwenASR-tauri"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on formula: "ffmpeg"
  depends_on macos: :tahoe

  app "QwenASR Studio.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/QwenASR Studio.app"],
        must_succeed: false
  end
end
