cask "meeting-audio" do
  version "1.0.0"
  sha256 "0e5d86810dfc44fd51c9c850998f867ad63ddfc9168cedb8151e3ce06f01c689"

  url "https://github.com/fharper/meeting-audio/releases/download/#{version}/MeetingAudio.app.zip"
  name "Meeting Audio"
  desc "Menubar app that switches the sound output to a meeting device"
  homepage "https://github.com/fharper/meeting-audio"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MeetingAudio.app"

  uninstall quit: "com.fharper.meetingaudio"

  zap trash: "~/Library/Preferences/com.fharper.meetingaudio.plist"

  caveats <<~EOS
    Meeting Audio is not notarized, so macOS blocks its first launch.
    To allow it: System Settings > Privacy & Security > Open Anyway.
  EOS
end
