# Abakum Tap

## app-ctlr (macOS experiment)

Use `app-ctlr` instead of `ctlr` or `go-ctlr`: they share the same settings
and LaunchAgent. To switch from the `ctlr` cask, run `brew uninstall ctlr` first.
To switch from `go-ctlr`, run `ctlr uninstall && brew uninstall go-ctlr` first.

From your graphical session, without `sudo`:

```sh
brew install abakum/tap/app-ctlr
```

Use `brew upgrade app-ctlr` to update or `brew uninstall app-ctlr` to remove it.

Homebrew installs `ctlr.app` in `/Applications` by default and configures
autostart by running `ctlr install --non-interactive` from inside the installed
app. It does not link a command into `PATH`. Grant Accessibility to `ctlr.app`
in System Settings > Privacy & Security and check Input Monitoring if needed.
Sign out and back in to verify that the LaunchAgent switches input sources.

If setup fails, address the reported problem and rerun
`/Applications/ctlr.app/Contents/MacOS/ctlr install`. If you
used `--appdir`, use the same app directory for upgrades and in the manual
command. Gatekeeper may block this ad hoc-signed, unnotarized build. If you
trust the release, approve the app in System Settings before retrying.
Uninstall runs the app's `ctlr uninstall` before removing
it and stops if required cleanup fails. If a failed upgrade restores the old
app but not its LaunchAgent, rerun the setup command from the restored app.

The app's path stays the same across upgrades, but macOS may still ask for
Accessibility or Input Monitoring again. This is the behavior the cask is
intended to test.

## ctlr (macOS and Linux)

Install the input-source switcher on macOS (Apple Silicon or Intel) or Linux
(x86-64) with a current Homebrew. Run these commands from your graphical desktop
session without `sudo`:

```sh
brew install abakum/tap/ctlr
```

The cask configures autostart and starts the switcher. If it warns that setup
failed, address the reported problem and run `ctlr install` from the same
desktop account. To update or remove the cask:

```sh
brew upgrade ctlr
brew uninstall ctlr
```

An upgrade refreshes autostart. Uninstall stops the switcher and removes its
autostart before removing the binary. If cleanup fails, address the reported
error and retry `brew uninstall ctlr` from your graphical desktop session.

Homebrew runs automatic setup before linking the `ctlr` command. The cask
checks for an occupied command path first, but if linking or Homebrew's final
registration fails after setup, the switcher or its autostart entries can remain
even though Homebrew reports a failed install. If needed, run `ctlr uninstall`
using the binary from that installation if it is still available.

The cask's uninstall hook delegates desktop cleanup to the installed `ctlr`
binary. Starting with the release after 0.7.16, that command also removes its
background log and, on macOS, a saved binding file only if both keys match the
built-in defaults. Custom bindings are kept. A failure to
remove the log or redundant bindings warns but does not block package removal.
If required cleanup fails, the log and bindings are left alone and normal cask
removal stops. Manual `ctlr uninstall` will perform the same user cleanup
without removing the package. These changes do not apply to 0.7.16: when
upgrading from it, Homebrew uses the saved 0.7.16 hook and binary to remove
that version.

To build `ctlr` from the release sources on macOS or Linux, use the `go-ctlr`
formula instead. Homebrew installs Go as a build dependency and, on Linux,
installs the formula's `libx11`, `libxcb`, and `libxtst` dependencies:

```sh
brew install abakum/tap/go-ctlr && ctlr install
```

The `ctlr` cask and `go-ctlr` formula both install the `ctlr` command. On macOS,
`app-ctlr` also shares their settings and LaunchAgent. Install only one of the
three.

The `go-ctlr` formula does not manage autostart. To upgrade and refresh
autostart, run `brew upgrade go-ctlr && ctlr install`. To remove the formula,
run `ctlr uninstall && brew uninstall go-ctlr`.

Run `ctlr console` as your desktop user for diagnostics. Do not use
`brew services` or run `ctlr` as root.

On macOS, grant Accessibility permission in System Settings > Privacy & Security >
Accessibility and restart ctlr. The release binaries are not Developer ID-signed
or notarized; Gatekeeper may warn or block them.

On Linux, the prebuilt cask requires system glibc 2.34 or newer and
`libxcb.so.1` (`libxcb1` on Debian). It does not install these through Homebrew.
Wayland capture requires appropriate device-specific evdev permissions. On
Linux ARM, use `go-ctlr` to build from source. See the
[ctlr documentation](https://github.com/abakum/ctlr#run) for desktop
integration, GNOME extension support, and input-device permissions.

## ctlr (Windows)

Install the prebuilt Windows release with Scoop (64-bit or 32-bit):

```powershell
scoop bucket add abakum https://github.com/abakum/homebrew-tap
scoop install abakum/ctlr
```

The [Update via GitHub API](https://github.com/abakum/homebrew-tap/actions/workflows/latest.yml)
workflow (`latest.yml`) updates the Scoop manifest, the `ctlr` and `app-ctlr`
casks, and the `go-ctlr` formula from the latest `ctlr` release. It is triggered
manually, not when a `ctlr` release is published.

## drTags

Install the prebuilt `drt` command on macOS (Apple Silicon or Intel) or Linux (x86-64):

```sh
brew install abakum/tap/drt
```

On Linux, the release binary needs system GTK 3 (`libgtk-3.so.0`) and glibc 2.34
or later. On macOS, the binaries are not Developer ID-signed or notarized.

On Windows x64, use Scoop:

```powershell
scoop bucket add abakum https://github.com/abakum/homebrew-tap
scoop install abakum/drt
```

Neither package configures DaVinci Resolve or desktop integration. To enable it,
run `drt -h` and confirm the installation prompt. If enabled, run `drt -h` and
confirm removal before upgrading or uninstalling the package: shortcuts can
point to the old version's executable. Enable the integration again after
upgrading if needed.

## Crocson (macOS and Linux)

Use a current Homebrew on macOS (Apple Silicon or Intel) or Linux (x86-64):

```sh
brew install abakum/tap/crocson
brew upgrade crocson
brew uninstall crocson
```

On Linux, Homebrew installs the `crocson` command and a menu entry with its
icon for the installing user. The menu entry does not require adding the
Homebrew prefix to your desktop's `PATH` or `XDG_DATA_DIRS`. An existing Linux
formula installation is not migrated automatically.

## How do I install on Windows?

### Via winget
- `winget install abakum.crocson`
- `winget upgrade abakum.crocson`

### Via scoop
- `scoop bucket add abakum https://github.com/abakum/homebrew-tap`
- `scoop bucket list`
- `scoop install crocson`
- `scoop update crocson`

## How do I run on macOS?

`open /Applications/crocson.app`

## How do I run on Linux?

- `crocson`
- `gtk-launch com.github.abakum.crocson`

## How do I run on Windows?

`crocson`
