cask "arin" do
  version "0.4.0"
  sha256 "dec62c4f42b2da35d8ada13a12c31aa7477df16765e454c41f02ae4f5ea28741"

  url "https://github.com/sozercan/arin/releases/download/v#{version}/arin-v#{version}.dmg"
  name "Arin"
  desc "Finds caches, build output and stale worktrees that are safe to delete"
  homepage "https://github.com/sozercan/arin"

  depends_on macos: :tahoe

  app "Arin.app"
  binary "#{appdir}/Arin.app/Contents/Helpers/arin"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Arin.app"], sudo: false
  end

  zap trash: [
    "~/Library/Preferences/com.sertacozercan.Arin.plist",
    "~/Library/Saved Application State/com.sertacozercan.Arin.savedState",
  ]
end
