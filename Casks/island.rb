cask "island" do
  # Updated by .github/workflows/cask.yml from the latest stable release.
  version "1.15.2"
  sha256 "22e183401dd4a3d69749113085d8c6d39fe8f1e61c4737d5c97dcb987b867225"

  url "https://github.com/Rubyherp/island-oss/releases/download/v#{version}/Island.dmg"
  name "Island"
  desc "Notch and menu bar controls for media, meetings, and files"
  homepage "https://github.com/Rubyherp/island-oss"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Island.app"

  caveats do
    <<~EOS
      Island is ad-hoc signed and has not been notarized by Apple.
      If macOS blocks launch, review https://support.apple.com/en-us/102445
    EOS
  end
end
