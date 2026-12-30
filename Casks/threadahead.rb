cask "threadahead" do
  version "1.18.0"
  sha256 "5457edaa099c4907506245b8eb8c9db00ca4d9f12861c630febb781c54443367"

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
