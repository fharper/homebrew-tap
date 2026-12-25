cask "qr-to-clipboard" do
  version "1.0.0"
  sha256 "f0b282f65fcde8a0e1000dfd4cd26ad9ba2a4de0e1bce7a8f76390313a4c35ef"

  url "https://github.com/fharper/qr-to-clipboard/releases/download/#{version}/QRToClipboard.app.zip"
  name "QR to Clipboard"
  desc "One-shot app that copies the QR codes on screen to the clipboard"
  homepage "https://github.com/fharper/qr-to-clipboard"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "QR to Clipboard.app"

  caveats <<~EOS
    QR to Clipboard is not notarized, so macOS blocks its first launch.
    To allow it: System Settings > Privacy & Security > Open Anyway.
  EOS
end
