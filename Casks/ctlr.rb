cask "ctlr" do
  arch arm: "arm64", intel: "amd64"
  os macos: "macos", linux: "linux"

  version "0.7.15"

  on_macos do
    on_arm do
      sha256 "df4ef64a935ac89c985a87a5a41e5a10268cf51f4217246222b78d35383e5691" # macos-arm64
    end
    on_intel do
      sha256 "437f636c67281676159e773ff460b7c027a61efa44a611f813720c5b5d84314d" # macos-amd64
    end
  end
  on_linux do
    sha256 "7b15a4286bd2dcdcd2492e7ceec2fb030a39afd2439f29c6b78e055099962d80" # linux-amd64
    depends_on arch: :x86_64
    depends_on formula: ["libx11", "libxcb", "libxtst"]
  end

  url "https://github.com/abakum/ctlr/releases/download/v#{version}-lw/ctlr-#{version}-#{os}-#{arch}.tar.gz"
  name "ctlr"
  desc "Switch input sources with left and right modifier taps"
  homepage "https://github.com/abakum/ctlr"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)-lw$/i)
    strategy :github_latest
  end

  generated_script "install-ctlr.sh", content: <<~'SH'
    #!/bin/sh
    if [ -e "$1" ] || [ -L "$1" ]; then
      printf 'Error: %s already exists. ctlr and go-ctlr cannot share this command.\n' "$1" >&2
      exit 1
    fi

    if ! "${0%/*}/ctlr" install --non-interactive; then
      quoted_path=$(printf '%s' "$1" | sed "s/'/'\\\\''/g")
      printf "Warning: ctlr setup did not complete. Rerun from your graphical session without sudo:\n  '%s' install\n" "$quoted_path" >&2
    fi
  SH
  installer script: {
    executable: "install-ctlr.sh",
    args:       ["#{HOMEBREW_PREFIX}/bin/ctlr"],
  }
  binary "ctlr"

  uninstall script: {
    executable:   "ctlr",
    args:         ["uninstall", "--non-interactive"],
    must_succeed: true,
  }

  caveats <<~EOS
    Install, upgrade and uninstall from your graphical session without sudo.

    On macOS, grant Accessibility permission in System Settings > Privacy &
    Security > Accessibility, then restart ctlr. Release binaries are not
    Developer ID-signed or notarized; Gatekeeper may warn or block them.

    On Linux, the prebuilt binary requires glibc 2.34 or newer. Wayland input
    capture requires appropriate device-specific evdev permissions.
  EOS
end
