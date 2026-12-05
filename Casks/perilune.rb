cask "perilune" do
  version "0.1.12"
  sha256 "3e8b48d64cfac815b4663fdd99fedabb6f1664edf28adab57265b677550827a4"

  url "https://github.com/fuyu-myk/perilune/releases/download/v#{version}/Perilune-#{version}-macos-universal.zip"
  name "Perilune"
  desc "Terminal whose sessions outlive its windows"
  homepage "https://github.com/fuyu-myk/perilune"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Perilune.app"
  binary "#{appdir}/Perilune.app/Contents/MacOS/peri"

  zap trash: [
    "~/.config/perilune",
    "~/Library/Application Support/Perilune",
    "~/Library/Caches/Perilune",
  ]
end
