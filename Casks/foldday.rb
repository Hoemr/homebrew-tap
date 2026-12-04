cask "foldday" do
  version "1.3.4"
  sha256 "7db6b5f06bea0d6a65149cf055ad80855b9b9ab956e000cf5066a937c5a02145"

  url "https://github.com/Hoemr/FoldDay/releases/download/v#{version}/FoldDay.app.zip"
  name "FoldDay"
  desc "MacBook clamshell keep-awake and Bluetooth proximity lock"
  homepage "https://github.com/Hoemr/FoldDay"

  depends_on macos: :sonoma

  app "FoldDay.app"

  uninstall quit: "local.lidawake"

  caveats <<~EOS
    macOS may ask for first-launch approval for this build.
    https://support.apple.com/en-us/102445

    Before uninstalling, remove the power helper in FoldDay Settings if you installed it.
  EOS
end
