cask "kafes" do
  version "0.1.0"
  sha256 "25a39e7e4f397c7123654c059a15d3ebecb66679e92d0ae39593c4094a88a8a0"

  url "https://github.com/sozercan/kafes/releases/download/v#{version}/kafes-v#{version}.dmg"
  name "Kafes"
  desc "Shows apps from a Windows PC as native windows"
  homepage "https://github.com/sozercan/kafes"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Kafes.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Kafes.app"], sudo: false
  end

  zap trash: [
    "~/Applications/Kafes",
    "~/Library/Application Support/Kafes",
    "~/Library/Preferences/dev.kafes.Kafes.plist",
    "~/Library/Saved Application State/dev.kafes.Kafes.savedState",
    "~/Library/WebKit/dev.kafes.Kafes",
  ]
end
