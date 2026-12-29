cask "calendar-notifier" do
  version "1.0.0"
  sha256 "294b79584b9ff112da7fd57aa598174c1166f32880cf576230f2ce3ca6969837"

  url "https://github.com/fharper/calendar-notifier/releases/download/#{version}/CalendarNotifier.app.zip"
  name "Calendar Notifier"
  desc "Menubar app that notifies you at each Google Calendar event's own reminder times"
  homepage "https://github.com/fharper/calendar-notifier"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "CalendarNotifier.app"

  uninstall quit: "dev.fred.calendar-notifier"

  zap trash: [
    "~/Library/Group Containers/8G7M8945JH.dev.fred.calendar-notifier",
    "~/Library/Preferences/dev.fred.calendar-notifier.plist",
  ]

  caveats <<~EOS
    Calendar Notifier is not notarized, so macOS blocks its first launch.
    To allow it: System Settings > Privacy & Security > Open Anyway.
  EOS
end
