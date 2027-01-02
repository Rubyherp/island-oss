<p align="center">
  <img src="Assets/IslandIcon.png" width="96" alt="">
</p>

<h1 align="center">Island</h1>

<p align="center">
  <strong>Music, meetings and files, a hover away from your Mac’s notch.</strong><br>
  Works on external displays too, right at the top of the screen.
</p>

<p align="center">
  <a href="https://github.com/Rubyherp/island-oss/releases/latest/download/Island.dmg"><strong>Download Island.dmg ↓</strong></a>
  &nbsp; · &nbsp; <a href="#installation">Install</a>
  &nbsp; · &nbsp; <a href="docs/GUIDE.md">User guide</a>
  &nbsp; · &nbsp; <a href="CHANGELOG.md">What’s new</a>
</p>

<p align="center">
  <code>v1.15.2</code> &nbsp; <code>macOS 14+</code> &nbsp; <code>Apple Silicon</code>
</p>

<p align="center">
  <img src="Assets/IslandPreview.png" width="840" alt="Island’s expanded Music panel with sample artwork, playback controls, a seek bar, volume and tabs for Focus, Mixer, Calendar, Tasks and Shelf">
  <br><sub>The Music panel with sample data. Choose which tabs appear and arrange them in Settings.</sub>
</p>

## A glance, a hover, a click

**Glance** at the notch to see how long you have until your next meeting. **Hover** to
check what’s playing or switch headphones. **Click** to open the full panel, then pin it
while you work or press **Esc** to tuck it away.

| When you want to… | Try this |
| --- | --- |
| Hear a call over your music | Turn down just the music app in **Mixer**. Other apps keep their volume. |
| Move a file between windows | Drag it to **Shelf**, switch windows, then drag it out. You can also preview it or send it with AirDrop. |
| Start a focused session | Pick a **Focus** preset or start a timer from a calendar event. The countdown stays beside the notch. |
| Catch the next meeting | Use **Calendar** to join from the reminder card when the event has a meeting link. |
| Find something you just copied | Turn on **Clipboard**, then search text and images or pin a frequent snippet. History starts off. |
| Read text from another window | Pick a window in **Screen Watch** and copy text from the live view with OCR. |

Island controls Apple Music, Spotify and [YouTube in Firefox](docs/GUIDE.md#youtube-and-youtube-music-in-firefox).
The [feature reference](docs/GUIDE.md#feature-reference) also covers downloads, screenshots,
weather, reminders, camera tools and system controls.

## Installation

### Homebrew (no Xcode required)

On Apple Silicon Macs running macOS 14 or later, install the latest packaged release
in Applications. Quit Island first. If you already installed the DMG, move that copy
out of Applications before installing the cask.

```sh
brew tap Rubyherp/island https://github.com/Rubyherp/island-oss.git
brew install --cask Rubyherp/island/island
```

Open **Island** from Applications. To update, quit Island and run
`brew upgrade --cask Rubyherp/island/island`.

If macOS blocks Island, follow the [first-launch steps](#if-macos-blocks-island).

### Download the DMG

The DMG is for **Apple Silicon Macs running macOS 14 or later**. The audio visualizer
requires 14.2 and per-app volume requires 14.4. Testing has focused on macOS 26.

1. [Download Island.dmg](https://github.com/Rubyherp/island-oss/releases/latest/download/Island.dmg). Quit any running copy of Island.
2. Open the disk image, drag **Island** to **Applications**, then eject the disk image.
3. Open **Island** from Applications. Pick your sections in the welcome guide. Use the capsule in the menu bar to reopen the panel, change settings or quit.

### If macOS blocks Island

The Homebrew cask and DMG both install an ad-hoc signed app that Apple hasn’t
notarized. If macOS says it can’t verify Island, follow these steps only if you
trust the download and got it from the official tap or release linked above.

1. Try opening **Island** from **Applications**, then dismiss the warning.
2. Open **Apple menu  → System Settings → Privacy & Security**.
3. Scroll down to **Security**. Find the message about **Island** and click **Open Anyway**.
4. Authenticate if prompted, then confirm that you want to open **Island**.

If macOS reports malware or says the app is damaged, stop and follow
[Apple’s guidance](https://support.apple.com/en-us/102445).

<details>
<summary>Verify the DMG with SHA-256</summary>

Download [SHA256SUMS](https://github.com/Rubyherp/island-oss/releases/latest/download/SHA256SUMS)
from the same release as the disk image. With both files in Downloads, run the following in Terminal.

```sh
cd ~/Downloads
grep '  Island[.]dmg$' SHA256SUMS | shasum -a 256 -c -
```

Look for `Island.dmg: OK`. This checks that the file matches the release checksum.

</details>

### Homebrew (build from source)

With Xcode 27 selected, Homebrew can build the latest commit on `main`.
Quit any running copy of Island first.

```sh
brew tap Rubyherp/island https://github.com/Rubyherp/island-oss.git
brew install --formula --HEAD Rubyherp/island/island
island
```

The `island` command opens Homebrew’s copy. Any copy in Applications stays separate.
To update, quit Island, run `brew upgrade --formula --fetch-HEAD Rubyherp/island/island`, then
run `island` again. The build is ad-hoc signed, so macOS may ask for permissions again.

## Privacy and permissions

Island runs locally without an account or analytics. You can skip any permission during
setup. For example, Calendar access enables meeting reminders and Accessibility enables
the volume and brightness overlays. Clipboard history is stored on your Mac when enabled.

Weather sends search text and forecast coordinates to Open-Meteo. Artwork can come from
Spotify or YouTube, and the optional update check contacts GitHub. Read the
[permission guide](docs/GUIDE.md#permissions), [data details](docs/GUIDE.md#privacy)
and [security policy](SECURITY.md).

## Build from source

Use Xcode 27 with its command-line tools selected. The app uses Swift, SwiftUI and AppKit
with no third-party packages to install.

```sh
git clone https://github.com/Rubyherp/island-oss.git
cd island-oss
./scripts/build.sh
open build/Island.app
```

[Development and tests](docs/DEVELOPMENT.md) · [CI](docs/CI.md) · [Signing and releases](docs/RELEASE.md) · [Contributing](CONTRIBUTING.md)

## License and branding

Copyright © 2026 Rubyherp and the [Island contributors](AUTHORS.md).

Island’s software and documentation are licensed under the
[GNU General Public License, version 3 only](LICENSE) (`GPL-3.0-only`).
Island comes without warranty to the extent permitted by law.

The Island name and logo are reserved separately. See [Branding](BRANDING.md)
for logo permissions and how to distribute a modified app under your own name.
