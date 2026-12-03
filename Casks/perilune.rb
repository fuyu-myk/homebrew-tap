cask "perilune" do
  version "0.1.10"
  sha256 "379161a4b2417b7d040fe08f1d1cbd178b188f689f2c8bcb23170155c1bd59e1"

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
