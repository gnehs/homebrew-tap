cask "bearwarden" do
  arch arm: "arm64", intel: "x64"

  version "0.1.28"
  sha256 arm:   "cb7e4d02ffad883e03107003285ec27546b38afa041b56f30c6510404a9b87cd",
         intel: "b34414de03492c7991578d51e86a7d0f2d63dcde66e89b810825e78a920590d1"

  url "https://github.com/gnehs/BearWarden/releases/download/#{version}/bearwarden-#{version}-#{arch}.dmg"
  name "BearWarden"
  desc "Experimental local-first desktop password manager"
  homepage "https://github.com/gnehs/BearWarden"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "BearWarden.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/BearWarden.app"],
        must_succeed: false
  end
end
