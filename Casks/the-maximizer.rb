cask "the-maximizer" do
  version "1.0.0"
  sha256 "7eceeb1ab70e501451d27fc13aaeff0548d2e3a79a0b0fb49d29abf9ba381f7e"

  url "https://github.com/fharper/the-maximizer/releases/download/#{version}/TheMaximizer.app.zip"
  name "The Maximizer"
  desc "Menubar app that keeps maximized windows maximized when the displays change"
  homepage "https://github.com/fharper/the-maximizer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "The Maximizer.app"

  uninstall quit: "dev.fred.the-maximizer"

  zap trash: "~/Library/Preferences/dev.fred.the-maximizer.plist"

  caveats <<~EOS
    The Maximizer is not notarized, so macOS blocks its first launch.
    To allow it: System Settings > Privacy & Security > Open Anyway.
  EOS
end
