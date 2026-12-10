class GoCtlr < Formula
  desc "Switch input sources with left and right modifier taps"
  homepage "https://github.com/abakum/ctlr"
  url "https://github.com/abakum/ctlr/archive/refs/tags/v0.7.22-lw.tar.gz"
  version "0.7.22"
  sha256 "28f94dfc97be6fd42255db60777df35ee6379c782eaa1f8dfadefc3518b3dad3"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)-lw$/i)
    strategy :github_latest
  end

  depends_on "go" => :build

  on_linux do
    depends_on "libx11"
    depends_on "libxcb"
    depends_on "libxtst"
  end

  def install
    ENV["CGO_ENABLED"] = "1"
    package = File.file?("main_unix.go") ? "." : "./cmd/ctlr"
    system "go", "build", *std_go_args(ldflags: "-s -w", output: bin/"ctlr"), package
  end

  def caveats
    <<~EOS
      Run ctlr console as your desktop user to diagnose input capture.
      Run ctlr install to configure autostart at graphical sign-in and start ctlr.
      After upgrading, rerun ctlr install to refresh autostart and restart ctlr.
      Run ctlr uninstall before brew uninstall go-ctlr to remove autostart.

      On macOS, grant Accessibility permission in System Settings > Privacy &
      Security > Accessibility, then restart ctlr.

      On Linux, Wayland input capture requires appropriate device-specific
      evdev permissions; do not run ctlr as root.
    EOS
  end

  test do
    # Even --help and --version start the switcher in this release.
    assert_predicate bin/"ctlr", :executable?
  end
end
