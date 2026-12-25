cask "rain" do
  version "1.1.0"
  sha256 "6d11b509a00b66052c32ab6ad7c21a860bab1c811d2f56699d7a58b98b13aab5"

  url "https://github.com/fharper/rain/releases/download/#{version}/rain.app.zip"
  name "Rain"
  desc "Menubar app that plays rainforest sounds"
  homepage "https://github.com/fharper/rain"

  livecheck do
    url :url
    regex(/^v?(.+)$/i)
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "rain.app"

  uninstall quit: "dev.fred.rain"

  zap trash: [
    "~/Library/Application Scripts/dev.fred.rain",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.fred.rain.sfl*",
    "~/Library/Containers/dev.fred.rain",
  ]

  caveats <<~EOS
    Rain is not notarized, so macOS blocks its first launch.
    To allow it: System Settings > Privacy & Security > Open Anyway.
  EOS
end
