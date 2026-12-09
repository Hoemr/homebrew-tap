cask "foldday" do
  version "1.3.6"
  sha256 "d92943ebce9d50686436c7dc8f7a418aaea0aa3b4004d0823a5372073faccafe"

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
