cask "noodle" do
  version "0.1.17"
  sha256 "76fdcd1c0d58eafe7e0de2308908252334530fd8dd47dc70247f85d77a77a51c"

  url "https://github.com/richstokes/Noodle/releases/download/v#{version}/Noodle.dmg"
  name "Noodle"
  desc "Shows the key, tempo and scales for the song playing in Spotify or Apple Music"
  homepage "https://github.com/richstokes/Noodle"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Noodle.app"

  zap trash: [
    "~/Library/Application Support/Noodle",
    "~/Library/Preferences/com.richstokes.noodle.plist",
  ]
end
