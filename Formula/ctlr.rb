class Ctlr < Formula
  desc "Switch input sources with left and right modifier taps"
  homepage "https://github.com/abakum/ctlr"
  version "0.7.12"
  license "MIT"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)-lw$/i)
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/abakum/ctlr/releases/download/v#{version}-lw/ctlr-#{version}-macos-arm64.tar.gz"
      sha256 "b358b415a9a2caa0808183c998446da628a3717684ebb44d900a10afef46cd7f"
    end
    on_intel do
      url "https://github.com/abakum/ctlr/releases/download/v#{version}-lw/ctlr-#{version}-macos-amd64.tar.gz"
      sha256 "4f9883460abe31c868fdc9d68e8494c954bdea261d0d50a25b6eb5c7af4437e0"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    depends_on "libx11"
    depends_on "libxcb"
    depends_on "libxtst"

    on_intel do
      url "https://github.com/abakum/ctlr/releases/download/v#{version}-lw/ctlr-#{version}-linux-amd64.tar.gz"
      sha256 "6a2e603b7fedd4328bb2dff4ccb6372da2ce494a0b18a621fd37d1e90d619df6"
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
