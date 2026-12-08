# Abakum Tap

## ctlr (macOS and Linux)

Install the input-source switcher on macOS (Apple Silicon or Intel) or Linux
(x86-64, glibc 2.34 or newer):

```sh
brew install abakum/tap/ctlr
```

To build `ctlr` from the release sources on macOS or Linux, use the `go-ctlr`
formula instead. Homebrew installs Go as a build dependency:

```sh
brew install abakum/tap/go-ctlr
```

Both formulas install the `ctlr` command, so install only one of them.

Run `ctlr console` as your desktop user for diagnostics. Run `ctlr install` to
configure autostart at graphical sign-in and start the switcher. After
upgrading the installed formula (`brew upgrade ctlr` or `brew upgrade go-ctlr`),
rerun `ctlr install` to refresh autostart and restart it. Before removing the
package, run `ctlr uninstall`, then `brew uninstall ctlr` or
`brew uninstall go-ctlr` as appropriate.
Do not use `brew services` or run ctlr as root.

On macOS, grant Accessibility permission in System Settings > Privacy & Security >
Accessibility and restart ctlr. The release binaries are not Developer ID-signed
or notarized; Gatekeeper may warn or block them.

On Linux, X11/XTest/XCB runtime libraries are required. Wayland capture requires
appropriate device-specific evdev permissions. On Linux ARM, use `go-ctlr` to
build from source: the prebuilt `ctlr` formula is available only for x86-64 on
Linux. See the [ctlr documentation](https://github.com/abakum/ctlr#run)
for desktop integration, GNOME extension support, and input-device permissions.

## ctlr (Windows)

Install the prebuilt Windows release with Scoop (64-bit or 32-bit):

```powershell
scoop bucket add abakum https://github.com/abakum/homebrew-tap
scoop install abakum/ctlr
```

The `latest.yml` workflow updates the Scoop manifest and both Homebrew formulas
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
