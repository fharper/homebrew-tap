cask "menubar-counter" do
  version "1.0.0"
  sha256 "ac238a370ed3bc9a590437f250c28fd58d00bde46cddadb673fd5bbf421c9904"

  url "https://github.com/fharper/menubar-counter/releases/download/#{version}/MenubarCounter.app.zip"
  name "Menubar Counter"
  desc "Menubar app with a number that goes up by one on each click"
  homepage "https://github.com/fharper/menubar-counter"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Menubar Counter.app"

  uninstall quit: "dev.fred.menubar-counter"

  zap trash: "~/Library/Preferences/dev.fred.menubar-counter.plist"

  caveats <<~EOS
    Menubar Counter is not notarized, so macOS blocks its first launch.
    To allow it: System Settings > Privacy & Security > Open Anyway.
  EOS
end
