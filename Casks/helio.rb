cask "helio" do
  version "0.3.0"
  sha256 "0e7614c92ee29ceeb57e3d185b41d72ace5ac3fcc9479da8ee50265c73e14f75"

  url "https://github.com/sozercan/helio/releases/download/v#{version}/Helio-#{version}-mac.zip"
  name "Helio"
  desc "Privacy-focused Reddit client"
  homepage "https://github.com/sozercan/helio"

  auto_updates true
  depends_on macos: :tahoe

  app "Helio.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Helio.app"], sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Helio",
    "~/Library/Caches/com.sertacozercan.helio",
    "~/Library/HTTPStorages/com.sertacozercan.helio",
    "~/Library/Preferences/com.sertacozercan.helio.plist",
    "~/Library/Saved Application State/com.sertacozercan.helio~iosmac.savedState",
    "~/Library/WebKit/com.sertacozercan.helio",
  ]
end
