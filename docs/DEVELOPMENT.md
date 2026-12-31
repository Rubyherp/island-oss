# Building Island

Run these commands from the repository root unless you are cloning a fresh copy.

## Requirements

macOS 14 or later, with Xcode and its command-line tools selected to build. The beat-reactive
visualizer needs 14.2; per-app volume needs 14.4, because that is where a muted process tap
exists. There are no
third-party packages to install. Island has been built and checked on an Apple Silicon Mac
running macOS 26; Intel Macs and earlier releases are untested. The audio-tap implementation
needs macOS 14.2 or later, but that alone does not establish compatibility for the whole app.

## Build from source

```sh
git clone https://github.com/Rubyherp/island-oss.git
cd island-oss
./scripts/build.sh /private/tmp/island-build/Island.app
```

Quit any running copy of Island before installing or replacing it:

```sh
mkdir -p "$HOME/Applications"
ditto --norsrc /private/tmp/island-build/Island.app "$HOME/Applications/Island.app"
xattr -cr "$HOME/Applications/Island.app"
./scripts/verify-signing.sh "$HOME/Applications/Island.app"
open "$HOME/Applications/Island.app"
```

**Do not re-sign the copy.** `build.sh` signs with a stable local certificate, and macOS remembers
Calendar, Reminders and Automation grants against that certificate — so they survive every rebuild.
Re-signing ad-hoc gives the binary a new hash on each build and silently drops those grants.
`verify-signing.sh` prints which of the two you have.

Local builds are not notarized for distribution; [docs/RELEASE.md](RELEASE.md) covers the
Developer ID and notarization path. Building outside synced folders avoids Finder metadata that can
invalidate a signature. Without an output argument, `./scripts/build.sh` writes to `build/Island.app`.

It runs as a menu bar app: use the capsule icon to show the panel, open Settings, or quit.

The first launch opens a short guide — what Island is, the three ways in, which permissions it can
use (all optional, explained, with live state), and which sections to keep. After that the guide only
returns when the version changes, with that release's highlights. Both are in the menu bar under
**Welcome to Island** and **What's New** if you want them again.
**Settings → General → Open at login** starts it when you log in.

## Development and checks

`./scripts/test-all.sh` is the one local command for almost everything CI runs: it typechecks the
shipping configuration — the app as `build.sh` compiles it, with no test define, using the release entry point — and then runs all thirteen suites, reporting each one's status and exiting non-zero if
any failed. CI additionally runs `./scripts/check-version.sh` to keep `version.env` and the source
version in step. The individual scripts below exist to check a change in seconds while you work.

```sh
./scripts/test.sh
./scripts/test-layout.sh
./scripts/test-mixer.sh
./scripts/test-weather.sh
./scripts/test-shelf.sh
./scripts/test-access.sh
./scripts/test-hud.sh
./scripts/test-updates.sh
./scripts/test-diagnostics.sh
./scripts/test-surfaces.sh
./scripts/test-clipboard.sh
./scripts/test-clipboard-images.sh
./scripts/test-downloads.sh
./scripts/check-version.sh
./scripts/test-compile.sh
./scripts/build.sh /private/tmp/island-build/Island.app

# Optional Firefox checks (Node.js and Python 3 are test-only dependencies):
node Tests/FirefoxTests.js
python3 Tests/FirefoxHostTests.py /private/tmp/island-build/Island.app/Contents/MacOS/IslandBrowserHost
xcrun swiftc -module-cache-path build/ModuleCache Sources/AudioSpectrum.swift Sources/SpectrumAnalyzer.swift Tests/FirefoxAudioTests.swift -o /private/tmp/island-firefox-audio-tests -framework AppKit -framework CoreAudio -framework Accelerate
/private/tmp/island-firefox-audio-tests
```

Core tests cover timing, media metadata, favourite-state parsing, gesture thresholds, hover
behavior, focus-session persistence, spectrum analysis, system-HUD key stepping, expansion
haptics, shelf selection, calendar ordering, countdowns, duplicate detection, and alert
deduplication. Native layout checks exercise real NSPanel resizing,
compact/preview/full transitions, preference persistence, audio-route validation, activity-card
dismissal, and missing-file handling; they need a logged-in macOS desktop session.

Firefox checks cover tab selection, private-window exclusion from metadata, stale-track command
rejection, exact-tab activation, native message framing, local command delivery, and disconnect
cleanup. The audio check verifies process selection and disabled/paused silence; it does not
prove live audio capture. Live checks have covered Apple Music metadata and artwork, seeking,
favourite-state display, volume gestures, the output picker, shelf Quick Look, and the AirDrop
picker. Cross-device AirDrop delivery, Spotify-specific controls, favourite mutations, and file
dragging still want wider real-world testing, and physical haptics can only be judged on the
trackpad itself.

```text
Sources/       SwiftUI views, AppKit panels, state, and system integrations
Browser/       Firefox extension and bundled native messaging helper
Tests/         Core, native layout, and Firefox integration checks
Assets/        App icon, source artwork, and generation prompt
scripts/       Build, test, Firefox setup, and icon-generation scripts
```

Run `./scripts/build-icon.sh` to regenerate the bundled `.icns` from the source artwork.
Generated builds and caches are ignored by Git.
