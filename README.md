# Abakum Tap

## ctlr (macOS and Linux)

Install the input-source switcher on macOS (Apple Silicon or Intel) or Linux
(x86-64, glibc 2.34 or newer) with a current Homebrew. Run these commands from
your graphical desktop session without `sudo`:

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

To build `ctlr` from the release sources on macOS or Linux, use the `go-ctlr`
formula instead. Homebrew installs Go as a build dependency:

```sh
brew install abakum/tap/go-ctlr
ctlr install
```

Both packages install the `ctlr` command, so install only one of them.

For `go-ctlr`, rerun `ctlr install` after `brew upgrade go-ctlr` to refresh
autostart and restart the switcher. Run `ctlr uninstall` before
`brew uninstall go-ctlr`. Run `ctlr console` as your desktop user for
diagnostics. Do not use `brew services` or run `ctlr` as root.

On macOS, grant Accessibility permission in System Settings > Privacy & Security >
Accessibility and restart ctlr. The release binaries are not Developer ID-signed
or notarized; Gatekeeper may warn or block them.

On Linux, X11/XTest/XCB runtime libraries are required. Wayland capture requires
appropriate device-specific evdev permissions. On Linux ARM, use `go-ctlr` to
build from source: the prebuilt `ctlr` cask is available only for x86-64 on
Linux. See the [ctlr documentation](https://github.com/abakum/ctlr#run)
for desktop integration, GNOME extension support, and input-device permissions.

## ctlr (Windows)

Install the prebuilt Windows release with Scoop (64-bit or 32-bit):

```powershell
scoop bucket add abakum https://github.com/abakum/homebrew-tap
scoop install abakum/ctlr
```

The `latest.yml` workflow updates the Scoop manifest, Homebrew cask and formula
from the latest ctlr release.

## How do I install on macOS?

- `brew install --cask abakum/tap/crocson` then
- `brew upgrade --cask crocson`

Or
- `brew tap abakum/tap` then
- `brew install --cask crocson` then
- `brew upgrade --cask crocson`

## How do I install on Linux?

- `brew install abakum/tap/crocson` then
- `brew upgrade crocson`

Or
- `brew tap abakum/tap` then
- `brew install crocson` then
- `brew upgrade crocson`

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
