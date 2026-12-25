cask "the-switcheroo" do
  version "1.0.0"
  sha256 "fd072f9c7506df5bfcf4170676eb78b8a35cfe9c0cdfacd5bb4d0a26b6d413a7"

  url "https://github.com/fharper/the-switcheroo/releases/download/#{version}/the-switcheroo.plugin.zip"
  name "The Switcheroo"
  desc "OBS Studio dock with one button per recording mode"
  homepage "https://github.com/fharper/the-switcheroo"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on cask: "obs"
  depends_on macos: :ventura

  artifact "the-switcheroo.plugin",
           target: "~/Library/Application Support/obs-studio/plugins/the-switcheroo.plugin"

  caveats <<~EOS
    Restart OBS Studio, then open Docks > The Switcheroo.
  EOS
end
