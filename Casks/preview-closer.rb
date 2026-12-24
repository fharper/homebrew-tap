cask "preview-closer" do
  version "1.0.0"
  sha256 "4178e3b36656d163a2c06230dbc2a63838653d1a92f180678db7fdd97213ea83"

  url "https://github.com/fharper/preview-closer/releases/download/#{version}/PreviewCloser.app.zip"
  name "Preview Closer"
  desc "Menubar app that quits Preview once its last document is closed"
  homepage "https://github.com/fharper/preview-closer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Preview Closer.app"

  uninstall quit: "dev.fred.previewcloser"

  zap trash: [
    "~/Library/Application Support/Preview Closer",
    "~/Library/Preferences/dev.fred.previewcloser.plist",
  ]

  caveats <<~EOS
    Preview Closer is not notarized, so macOS blocks its first launch.
    To allow it: System Settings > Privacy & Security > Open Anyway.
  EOS
end
