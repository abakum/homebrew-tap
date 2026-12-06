# Abakum Tap

## ctlr (macOS and Linux)

Install the input-source switcher on macOS (Apple Silicon or Intel) or Linux
(x86-64, glibc 2.34 or newer):

```sh
brew install abakum/tap/ctlr
```

Run `ctlr console` as your desktop user for diagnostics. Run `ctlr install` to
configure autostart at graphical sign-in and start the switcher. After
`brew upgrade ctlr`, rerun `ctlr install` to refresh autostart and restart it.
Before removing the package, run `ctlr uninstall`, then `brew uninstall ctlr`.
Do not use `brew services` or run ctlr as root.

On macOS, grant Accessibility permission in System Settings > Privacy & Security >
Accessibility and restart ctlr. The release binaries are not Developer ID-signed
or notarized; Gatekeeper may warn or block them.

On Linux, X11/XTest/XCB runtime libraries are required. Wayland capture requires
appropriate device-specific evdev permissions. Linux ARM is not supported by the
published release. See the [ctlr documentation](https://github.com/abakum/ctlr#run)
for desktop integration, GNOME extension support, and input-device permissions.

The existing update workflows manage crocson only. For ctlr, update the formula's
version and all three SHA-256 hashes from a verified upstream release together.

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
