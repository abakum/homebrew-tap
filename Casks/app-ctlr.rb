cask "app-ctlr" do
  arch arm: "arm64", intel: "amd64"

  version "0.7.23"
  sha256 arm:   "bc0d698b4fad829003411e4f10dc2ce7289164aaa74b6877b4175e0628f6bde5",
         intel: "93e1a5b3191df0e878e07a927dc66fef22cdce7be2118e241809f11b3c2bedcb"

  url "https://github.com/abakum/ctlr/releases/download/v#{version}-lw/ctlr-#{version}-macos-#{arch}-app.tar.gz"
  name "ctlr"
  desc "Switch input sources with left and right modifier taps"
  homepage "https://github.com/abakum/ctlr"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)-lw$/i)
    strategy :github_latest
  end

  conflicts_with cask: "ctlr"
  depends_on :macos

  app "ctlr.app"

  preflight do
    command_path = HOMEBREW_PREFIX/"bin/ctlr"
    if command_path.exist? || command_path.symlink?
      odie "#{command_path} already exists. Uninstall ctlr or go-ctlr before installing app-ctlr."
    end
  end

  postflight do
    require "shellwords"

    ctlr = "#{appdir}/ctlr.app/Contents/MacOS/ctlr"
    system_command "/usr/bin/xattr",
                   args:         ["-d", "com.apple.quarantine", ctlr],
                   must_succeed: false,
                   print_stderr: false

    result = system_command ctlr,
                            args:         ["install", "--non-interactive"],
                            must_succeed: false,
                            print_stdout: true
    unless result&.success?
      opoo "ctlr setup did not complete. Rerun from your graphical session without sudo:\n" \
           "  #{ctlr.shellescape} install"
    end
  end

  uninstall script: {
    executable:   "#{appdir}/ctlr.app/Contents/MacOS/ctlr",
    args:         ["uninstall"],
    must_succeed: true,
  }

  caveats <<~EOS
    Install, upgrade and uninstall from your graphical session without sudo.
    Grant Accessibility to #{appdir}/ctlr.app in System Settings > Privacy & Security.
    Check Input Monitoring if needed, then sign out and back in to restart ctlr.
    This experimental build is not Developer ID-signed or notarized. Gatekeeper
    may block it, and macOS may ask for permissions again after an update.

    If Gatekeeper blocked setup and you trust the release, try opening
    #{appdir}/ctlr.app in Finder. Then go to System Settings > Privacy & Security,
    click Open Anyway for ctlr, and confirm. Once approved, run the interactive
    setup in Terminal to configure autostart:
      "#{appdir}/ctlr.app/Contents/MacOS/ctlr" install
  EOS
end
