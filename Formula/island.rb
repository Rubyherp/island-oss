class Island < Formula
  desc "Notch and menu bar controls for media, meetings, and files"
  homepage "https://github.com/Rubyherp/island-oss"
  license "GPL-3.0-only"
  head "https://github.com/Rubyherp/island-oss.git", branch: "main"

  depends_on xcode: :build
  depends_on macos: :sonoma

  def install
    ENV["ISLAND_SIGN_ID"] = "ad-hoc"
    # SwiftUI macros cannot start a nested sandbox inside Homebrew's build sandbox.
    inreplace "scripts/build.sh", "xcrun swiftc ", "xcrun swiftc -disable-sandbox "
    system "./scripts/build.sh"
    prefix.install "build/Island.app"
    (bin/"island").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_prefix}/Island.app" "$@"
    SH
    chmod 0755, bin/"island"
  end

  def caveats
    <<~EOS
      Quit any other copy of Island, then run `island` to launch:
        #{opt_prefix}/Island.app

      This local build is ad-hoc signed. macOS may ask you to grant
      permissions again after an upgrade.
    EOS
  end

  test do
    app = prefix/"Island.app"
    assert_predicate bin/"island", :executable?
    %w[Island IslandBrowserHost].each do |name|
      assert_predicate app/"Contents/MacOS"/name, :executable?
    end
    %w[Island.icns LICENSE BRANDING.md AUTHORS.md].each do |name|
      assert_path_exists app/"Contents/Resources"/name
    end
    system "plutil", "-lint", app/"Contents/Info.plist"
    system "codesign", "--verify", "--deep", "--strict", app
  end
end
