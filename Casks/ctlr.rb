cask "ctlr" do
  arch arm: "arm64", intel: "amd64"
  os macos: "macos", linux: "linux"

  version "0.7.16"

  on_macos do
    on_arm do
      sha256 "7630595681e9a9107a610e5d7973fb1a3a3de48869021c5a56b115405bee6d30" # macos-arm64
    end
    on_intel do
      sha256 "ec512561745a9d6eaaef28defd904360c5ebea09ec23ca4c398a2a31040e43d3" # macos-amd64
    end

    caveats <<~EOS
      Grant Accessibility permission in System Settings > Privacy & Security >
      Accessibility, then restart ctlr. Release binaries are not Developer
      ID-signed or notarized; Gatekeeper may warn or block them.
    EOS
  end
  on_linux do
    sha256 "b5ee7012acd2e22ddd647f76cbf9028036f0287562c4a873e4ceca8715f087da" # linux-amd64
    depends_on arch: :x86_64

    caveats <<~EOS
      The prebuilt binary requires system glibc 2.34 or newer and libxcb.so.1
      (libxcb1 on Debian). Wayland input capture requires appropriate
      device-specific evdev permissions.
    EOS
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
    if [ "$(uname -s)" = Linux ]; then
      glibc=$(/usr/bin/getconf GNU_LIBC_VERSION 2>/dev/null) || glibc=
      if ! printf '%s\n' "$glibc" | awk '
        /^glibc [0-9]+\.[0-9]+(\.[0-9]+)*$/ {
          split($2, version, ".")
          supported = version[1] > 2 || (version[1] == 2 && version[2] >= 34)
        }
        END { exit !supported }
      '; then
        printf 'Error: the prebuilt ctlr requires system glibc 2.34 or newer (detected: %s).\n' \
          "${glibc:-unknown}" >&2
        printf 'To try building ctlr from source instead (requires build dependencies):\n  brew install abakum/tap/go-ctlr\n' >&2
        exit 1
      fi
    fi

    if [ -e "$1" ] || [ -L "$1" ]; then
      printf 'Error: %s already exists. ctlr and go-ctlr cannot share this command.\n' "$1" >&2
      exit 1
    fi

    warn_setup_incomplete() {
      quoted_path=$(printf '%s' "$1" | sed "s/'/'\\\\''/g")
      printf "Warning: ctlr setup did not complete. Rerun from your graphical session without sudo:\n  '%s' install\n" "$quoted_path" >&2
    }

    ctlr="${0%/*}/ctlr"
    if [ "$(uname -s)" = Darwin ] && /usr/bin/xattr -p com.apple.quarantine "$ctlr" >/dev/null 2>&1; then
      if ! /usr/bin/xattr -d com.apple.quarantine "$ctlr"; then
        warn_setup_incomplete "$1"
        exit 0
      fi
    fi

    if ! "$ctlr" install --non-interactive; then
      warn_setup_incomplete "$1"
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

  caveats "Install, upgrade and uninstall from your graphical session without sudo."
end
