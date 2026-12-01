# Homebrew Cask。scripts/release.sh が version と sha256 を書き換えて tap（dcato/homebrew-tap）に置く。
# ここを直接編集した場合も、次のリリースで tap に反映される。
cask "flippy-viewer" do
  version "0.3.0"
  sha256 "0b99fe10f7f0aa0b5e5af9207c274c57415bd8a1323df6b7819218874b84de53"

  url "https://github.com/dcato/flippy-viewer/releases/download/v#{version}/flippy-viewer-#{version}-arm64.zip"
  name "Flippy Viewer"
  desc "Minimal comic and image viewer with instant page turns"
  homepage "https://github.com/dcato/flippy-viewer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Flippy Viewer.app"

  # Developer ID の署名と公証をしていない（ad-hoc 署名のみ）ので、ダウンロード時に付く quarantine 属性を外す。
  # これが無いと Gatekeeper に「開けません」と止められる。
  # Homebrew 7 で `postflight do ... end` は非推奨になったので、宣言的な postflight_steps を使う。
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Flippy Viewer.app"]
  end

  zap trash: [
    "~/Library/Application Support/flippy-viewer",
    "~/Library/Saved Application State/com.cato.flippy-viewer.savedState",
  ]
end
