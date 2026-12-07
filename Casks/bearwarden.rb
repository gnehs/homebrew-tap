cask "bearwarden" do
  arch arm: "arm64", intel: "x64"

  version "0.1.29"
  sha256 arm:   "7744e8cf1605a2d411f4ec0cbe9af423753707ad6f1b4b643d75672c70183dec",
         intel: "f3f4e10821ac2e4a09860c2b3d6ab1fd7fd530b9a8862e9fcf86837a3b36abe3"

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
