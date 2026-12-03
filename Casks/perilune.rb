cask "perilune" do
  version "0.1.8"
  sha256 "6b52e33ddbb9d6a523002809e67e1ef855d522a536bb85a7de1ca65e93f81af6"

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
