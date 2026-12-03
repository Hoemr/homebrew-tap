cask "foldday" do
  version "1.3.2"
  sha256 "f469096cfa1ff27e9e0e51f7183367fd62fbe0d212047ca40cde23fd5b105de7"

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
