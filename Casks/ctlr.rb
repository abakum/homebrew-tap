cask "ctlr" do
  arch arm: "arm64", intel: "amd64"
  os macos: "macos", linux: "linux"

  version "0.7.22"

  on_macos do
    on_arm do
      sha256 "2e7edbb30afc78fe668ee9cf0f0d14de7a4061a35d29934c601a19a8d9c06c3a" # macos-arm64
    end
    on_intel do
      sha256 "5c953c0eb2e40bde6aa88b4e31feaf6a28eb39310c8f4d267ce7a611475b3ee4" # macos-amd64
    end

    caveats <<~EOS
      Grant Accessibility permission in System Settings > Privacy & Security >
      Accessibility, then restart ctlr. Release binaries are not Developer
      ID-signed or notarized; Gatekeeper may warn or block them.
    EOS
  end
  on_linux do
    sha256 "41ed4501a1103ca382858599f4de820c71e5b4b0c67842c70587a4d82d4d4e5e" # linux-amd64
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

  on_macos do
    conflicts_with cask: "app-ctlr"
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
