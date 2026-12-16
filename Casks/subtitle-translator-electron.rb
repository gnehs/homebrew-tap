cask "subtitle-translator-electron" do
  version "2.2.0"
  sha256 "ba3290ac5b51db846f3fee8beed2d2f680045c09c8cd4cf18b1c4293f8985479"

  url "https://github.com/gnehs/subtitle-translator-electron/releases/download/#{version}/subtitle-translator_#{version}.dmg"
  name "Subtitle Translator"
  desc "Translate subtitle files using OpenAI-compatible APIs"
  homepage "https://github.com/gnehs/subtitle-translator-electron"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Subtitle Translator.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Subtitle Translator.app"],
        must_succeed: false
  end
end
