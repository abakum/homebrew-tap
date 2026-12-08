class Ctlr < Formula
  desc "Switch input sources with left and right modifier taps"
  homepage "https://github.com/abakum/ctlr"
  version "0.7.13"
  license "MIT"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)-lw$/i)
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/abakum/ctlr/releases/download/v#{version}-lw/ctlr-#{version}-macos-arm64.tar.gz"
      sha256 "3813aceb2520c26d9f73836fb3cabfcc74943994623dc7d22b522be33709c399"
    end
    on_intel do
      url "https://github.com/abakum/ctlr/releases/download/v#{version}-lw/ctlr-#{version}-macos-amd64.tar.gz"
      sha256 "f13ab4c008c88d5d415e7737391bfec4d5969aafc754bfbb8dcd9b9c443888f3"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    depends_on "libx11"
    depends_on "libxcb"
    depends_on "libxtst"

    on_intel do
      url "https://github.com/abakum/ctlr/releases/download/v#{version}-lw/ctlr-#{version}-linux-amd64.tar.gz"
      sha256 "65ba11e31cc658cbdde56d94109021d6195b0eaf09b9e93a5e3ec55cd2d55b06"
    end
  end

  def install
    bin.install "ctlr"
  end

  def caveats
    <<~EOS
      Run ctlr console as your desktop user to diagnose input capture.
      Run ctlr install to configure autostart at graphical sign-in and start ctlr.
      After upgrading, rerun ctlr install to refresh autostart and restart ctlr.
      Run ctlr uninstall before brew uninstall ctlr to remove autostart.

      On macOS, grant Accessibility permission in System Settings > Privacy &
      Security > Accessibility, then restart ctlr. Release binaries are not
      Developer ID-signed or notarized; Gatekeeper may warn or block them.

      On Linux, the prebuilt x86-64 binary requires glibc 2.34 or newer with
      X11/XTest/XCB runtime libraries. Wayland input capture requires appropriate
      device-specific evdev permissions; do not run ctlr as root.
    EOS
  end

  test do
    # This release starts the switcher even for --help or --version.
    assert_path_exists bin/"ctlr"
    assert_predicate bin/"ctlr", :executable?
  end
end
