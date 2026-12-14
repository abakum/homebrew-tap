cask "ctlr" do
  arch arm: "arm64", intel: "amd64"
  os macos: "macos", linux: "linux"

  on_macos do
    version "0.7.23"
    on_arm do
      sha256 "e290d6b113c1ddce17df1810904810b83a4ca9fc8c8f3979ca117f652a9e5365" # macos-arm64
    end
    on_intel do
      sha256 "dbcd4db9ef6eccbc9552502ff12a98f814c74a34d9a86959db777e1905ad344b" # macos-amd64
    end

    caveats <<~EOS
      Grant Accessibility permission in System Settings > Privacy & Security >
      Accessibility, then restart ctlr. Release binaries are not Developer
      ID-signed or notarized; Gatekeeper may warn or block them.
    EOS
  end
  on_linux do
    version "0.7.23"
    sha256 "f2f3d5c3c2cd166bac6b99b8d37350a29bfae8c34be14ab5c9199c4eeb3f261d" # linux-amd64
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
    args:         ["uninstall"],
    must_succeed: true,
  }

  caveats "Install, upgrade and uninstall from your graphical session without sudo."
end
