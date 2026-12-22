cask "threadahead" do
  version "1.16.0"
  sha256 "551616a7d3257da50f43922c66c206f501a737540ccc1bd8f5bd25da13474362"

  url "https://github.com/Hoemr/ThreadAhead/releases/download/v#{version}/ThreadAhead.dmg"
  name "ThreadAhead"
  desc "Local-first task and follow-up tracker for Apple Mail"
  homepage "https://github.com/Hoemr/ThreadAhead"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "ThreadAhead.app"

  uninstall quit: "org.threadahead.desktop"

  caveats <<~EOS
    This build is ad hoc signed and not notarized by Apple.
    Review Apple's first-launch guidance: https://support.apple.com/en-us/102445

    Try the demo without granting mail access. Full Disk Access is needed
    only when you connect Apple Mail.
  EOS
end
