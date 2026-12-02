cask "perilune" do
  version "0.1.6"
  sha256 "232bc53df4ea98f768970f4f568e156a4171443e4de69fbdb0dd38d5864a45d8"

  url "https://github.com/fuyu-myk/perilune/releases/download/v#{version}/Perilune-#{version}-macos-universal.zip"
  name "Perilune"
  desc "Terminal whose sessions outlive its windows"
  homepage "https://github.com/fuyu-myk/perilune"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Perilune.app"
  binary "#{appdir}/Perilune.app/Contents/MacOS/peri"

  zap trash: [
    "~/.config/perilune",
    "~/Library/Application Support/Perilune",
    "~/Library/Caches/Perilune",
  ]
end
