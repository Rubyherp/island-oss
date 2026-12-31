# Island user guide

[Download and install Island](../README.md#installation) · [Keyboard shortcuts](#getting-around) · [Permissions](#permissions) · [Firefox setup](#youtube-and-youtube-music-in-firefox) · [Privacy](#privacy)

## Getting around

- Hover over the notch to open the mini preview. Hover over its expand button for 0.16 seconds,
  or click it, to open the full panel. Tabs use the same hover delay.
- Five round buttons hang beside the expanded panel: sections (top left), pin (top right),
  mixer (right, under the pin), collapse (bottom left), and Settings (bottom right). The
  top-left button opens the section gallery — every tab, in your order, regardless of which
  tabs the strip is set to show — and becomes a back arrow while it is open. The mixer button
  jumps straight to the Mixer section and lights up while it is on screen. The bottom-left one
  collapses the panel unless you point it at a section under **Settings → General →
  Bottom-left button**, in which case it opens that section and highlights while you are there.
  **Settings → General → Corner controls** turns them all off and restores the header buttons.
- Click **Pin** to keep the panel open. The chevron or Escape collapses it. Instant closing is
  on by default; both delays are adjustable in Settings.
- The preview includes time, battery, music controls, a favourite star, volume, and the output
  picker. Preview and full-panel widths are independently adjustable in **Settings → Layout**.
- The Calendar tab shows the next three events. When nothing is playing and an event is within
  the hour, the collapsed notch shows a calendar icon and a countdown; the hover preview shows the
  next event regardless of distance. Click an event row to open that exact occurrence in Calendar.
  Within fifteen minutes of an event that carries a meeting link, its row, preview, and activity
  card offer **Join**. **Settings → Calendar** controls the glance, meeting alert lead, and which
  calendars appear.
- The Weather tab shows current conditions, four hours, and three days for the city in
  **Settings → Weather**. The temperature appears beside the collapsed notch when it is idle;
  an imminent calendar event takes that space instead. Precipitation chances sit under the
  hourly and daily icons when there is a chance. Units and the city are changed in the same pane.
- The Tasks tab shows the next incomplete reminders: today's tasks first, then older overdue
  work, then upcoming and undated tasks. It scrolls when there are more than three; the small
  down chevron beside **Open Reminders** means there is more below. Click the circle to mark one
  complete, or the title to open Reminders. **Settings → Reminders** controls access; the tab
  never edits titles, due dates, or lists.
- Scroll vertically over the music area to change volume; swipe right or left for next and
  previous. Sensitivity, direction, compact-view gestures, and haptics are all configurable.
- In the shelf, double-click to open, single-click to select, Command-click to add or remove,
  Shift-click for a range, Command-A for everything. Space or **Preview** opens Quick Look.
  AirDrop opens the native sharing picker so you choose the recipient.
- Removing a shelf shortcut never deletes the original file. The arrow opens the original; the
  magnifying glass reveals it in Finder.
- Activity cards dismiss after four seconds, stay while hovered, and open the relevant controls
  when clicked. Preview or disable them in **Settings → General**.

Keyboard commands apply while Island has keyboard focus. One optional global shortcut — set in
**Settings → General** — toggles the panel from anywhere; everything else is deliberately not
global:

| Shortcut | Action |
| --- | --- |
| Command-1 … Command-9 | Open the section in that position of the strip |
| Command-[ / Command-] | Previous / next section |
| Command-G | Open or close the section gallery |
| Command-I | Open full panel |
| Command-P | Open mini preview |
| Command-Shift-P | Pin/unpin |
| Command-comma | Open Settings |
| Escape | Close preview or collapse Island, depending on focus |
| / | Search clipboard history or Reminders, in those sections |
| 1 … 5 | Paste the nth clipboard entry (Clipboard section, when not typing) |
| Option-1 … Option-5 | The same, even while the search field has focus |

The customizable quick-control strip holds volume, output, Focus, Keep Awake, and an optional
named Apple Shortcut. Shortcuts run only when their button is clicked. Keep Awake
prevents idle display sleep, ends when Island quits, and does not override closing the lid or
sleeping the Mac yourself.

## Music

| Capability | Apple Music | Spotify | YouTube / YouTube Music in Firefox |
| --- | --- | --- | --- |
| Metadata and play/pause | Supported | Implemented; needs further live testing | Companion extension required |
| Seek and ±15-second jumps | When the track allows it | Depends on playback context | Videos with a finite duration |
| Previous / next | Supported | Supported | When the website provides the controls |
| Shuffle / repeat | Shuffle; repeat off / all / one | Shuffle; repeat off / all | Use the website |
| Artwork | Locally supplied album artwork | App icon | Thumbnail fetched from YouTube |
| Favourite star | Reads and toggles the current track's favourite state | Not supported | Use the website |
| Beat-reactive visualizer | App audio | App audio | All audible Firefox tabs, including private tabs |
| Open source | Opens Music | Opens Spotify | Activates the exact browser tab |

Automatic selection prefers an actively playing Firefox YouTube tab, then Spotify when both
native apps are open. Pin a preferred player in **Settings → Now Playing**. Seeking and
favourites check track identity before applying changes, so an intervening song change cannot
affect the wrong track.

## Permissions

Each permission is optional. Grant access when you need the corresponding feature.

| Permission | Needed for | Without it |
| --- | --- | --- |
| Automation | Reading and controlling Music or Spotify | Playback shows as unavailable; everything else works |
| Audio recording | The beat-reactive visualizer and per-app volume | Visualizer stays still; the Mixer cannot capture an app |
| Accessibility | Replacing the system volume and brightness HUDs | macOS keeps its own bezel |
| Calendar | The Calendar tab, its notch and preview countdown, meeting alerts, and creating a new event from the header's quick-add field | Calendar features stay off; everything else works |
| Reminders | The Tasks tab, backed by Apple Reminders: reading incomplete tasks, adding one, setting or clearing its due date, and ticking tasks complete | Reminders features stay off; everything else works |
| Screen Recording | Screen Watch: watching a window in the panel, freezing it, snapshots, and OCR on its frame | Screen Watch stays off; the Watch section shows the prompt again |
| Camera | Mirror mode: the live camera view and its snapshots | Mirror stays off with a message in its section |
| Microphone | The input-level meter shown in Mirror mode | The mirror and its snapshots still work; the meter stays flat |

**Settings → Now Playing → Automation access**, **Settings → Appearance → System HUD**,
**Settings → Calendar**, and **Settings → Reminders** each open the matching pane in Privacy &
Security, so nothing has to be hunted for. Gestures, haptics, and the shelf need no permission at
all. Weather is not a permission either: it uses the network, not your location — the city is
typed in Settings.

Screen Watch prompts for Screen Recording when you first watch a window, and Mirror prompts for
Camera (and Microphone for the level meter) when you start it. Screen Watch and Mirror are both
optional sections.

## System HUD

Island can replace the stock macOS volume and brightness bezel and add its own overlays for
charging, low battery, and Bluetooth devices. It is off by default: turn it on in
**Settings → Appearance → System HUD**.

Intercepting the volume and brightness keys needs **Accessibility** access, because consuming a
key event is the only way to stop macOS drawing its own HUD. Without the grant, Island leaves the
keys alone and macOS keeps its HUD — nothing breaks, the feature simply stays dormant.

With the HUD on, Island applies the change itself rather than forwarding the key: volume and
mute through Core Audio, brightness through the DisplayServices framework. Both move in the
same sixteen steps macOS uses, and holding a key repeats. Keys Island cannot act on — media
playback keys, brightness on a display with no adjustable brightness, volume on an output with
fixed volume, or mute on an output without a mute control — pass straight through to macOS, so
no control goes dead. When Island has the HUD on but cannot carry a key out, the overlay draws
a short message card saying why instead of staying silent.

Brightness covers the built-in display; external monitors keep their own hardware controls. The
overlay itself appears on the display whose island you are using — the display you are looking
at — so a brightness change made while working on an external monitor is reported there.
Battery and Bluetooth use the same overlay but need no permission: battery comes from
`IOPowerSources`, Bluetooth device names and levels from `system_profiler`. Low battery warns at
20% and 10% once per discharge cycle; charging resets the warning ladder. A Bluetooth audio route
change shows one Bluetooth HUD instead of also posting a second “Sound output changed” card, and
Island consumes the release of a media key it handled as well as the press, so macOS cannot draw
its stock bezel from the release.
DisplayServices is a private framework, so a later macOS release could change it. If that
happens Island reports brightness as unavailable and leaves those keys to macOS — and the HUD
says brightness is unavailable rather than nothing appearing.

The overlay sits under the notch, ignores the pointer entirely so it cannot block the panel, a
shelf drag, or Quick Look, dismisses itself after about a second, follows your accent colour,
and respects Reduce Motion.

## YouTube and YouTube Music in Firefox

Island ships a local companion extension for `www.youtube.com` and `music.youtube.com`. It
supports title and channel, thumbnail, play/pause, seeking, previous/next when the website
provides those controls, and clicking the artwork to activate the exact browser tab. Live
streams without a finite duration cannot be scrubbed. Favourites and shuffle/repeat are not
supported; use YouTube for those.

The visualizer captures Firefox app audio while selected browser media is playing, including
sound from other Firefox tabs (and private tabs if audible). It excludes other apps and the
microphone, analyses in memory, and never saves anything.

1. Build and install Island as above, then run `./scripts/install-firefox.sh`.
2. In Firefox open `about:debugging#/runtime/this-firefox`.
3. Choose **Load Temporary Add-on…** and select `Browser/Firefox/manifest.json`.
4. Reload an existing YouTube/YouTube Music tab, then play a video.
5. For visualization, enable **Settings → Now Playing → Beat-reactive audio**, choose Bars,
   Wave, or Dots, and allow macOS audio recording if asked. If it stays still, click **Retry**;
   Reduce Motion also disables capture.

The installer defaults to `~/Applications/Island.app`; pass a path if you installed elsewhere.
The native helper is bundled with Island, so there is no separate Python or Node runtime. No
localhost server is involved: metadata and short-lived commands pass through a user-private
directory in `~/Library/Caches/local.island.desktop/Firefox`, and the helper removes them when
Firefox disconnects. The extension runs only on those two hosts, excludes private windows, and
reads no cookies, history, microphone, or audio samples. Closed or disconnected tabs expire
within seconds; with multiple tabs, the most recently started playing one wins.

**Temporary add-ons are removed when Firefox restarts** — repeat step 3 afterwards. A permanent
standard-Firefox installation needs Mozilla signing, which this development build does not
have; see [Mozilla's temporary installation guide](https://extensionworkshop.com/documentation/develop/temporary-installation-in-firefox/).
To disconnect, remove the add-on and delete
`~/Library/Application Support/Mozilla/NativeMessagingHosts/local.island.firefox.json`.

## Privacy

Preferences, shelf paths, and timer state live in the `local.island.desktop` UserDefaults domain.
Shelf entries refer to your original files. Files that only exist in a temporary location
(screenshots, drag staging, clipboard images) are copied once into
`~/Library/Application Support/Island/ShelfFiles` so the row still opens after the source is
gone; originals are never modified or deleted. Clipboard history is off by default. When enabled,
copied text is stored in
`~/Library/Application Support/local.island.desktop/clipboard.json` and copied images in the
adjacent `clipboard-images/` folder; items marked concealed, transient, or auto-generated by their
source app are not saved.

Island has no backend and no analytics. It makes three outbound requests, each for what you see
on screen: a weather forecast from [Open-Meteo](https://open-meteo.com/) for the city you choose
(search text for city lookup and city coordinates for forecasts), a daily release check against GitHub's API (the app name and version only;
switch it off in **Settings → About → Updates**), and artwork for the current track (Spotify's
CDN or `i.ytimg.com`). The city name and coordinates live in the local preferences domain; no
device location is read. No track title, artist, listening history, reminder, or calendar data
is sent anywhere. Music apps, user-invoked Shortcuts, and macOS sharing services manage their own
connections, and AirDrop sends only when you choose to share through the system interface. Audio
is analysed in memory and never written to disk or uploaded. Lyrics come only from the track's
own file: Apple Music's embedded lyrics are read through AppleScript and no lyric service is
contacted. The last weather forecast is cached locally so the tab can show it offline.

Calendar access, when granted, lets Island read event titles, times, locations, calendar names
and colours, and structured event links through EventKit to draw the tab, countdown, preview,
and meeting alert, and lets the one-line quick-add field in the Calendar header create a new
event in the calendar you choose with the title and dates you type. Existing events are never
modified, and no event data leaves the Mac.

Reminders access, when granted, lets Island read incomplete reminder titles, due dates, list
names, and completion state to draw the Tasks tab. Island can create a reminder in the default
list from the one-line field (trailing words become its due date), set or clear a due date or
recurrence from the row clock, and tick a reminder off with five seconds of Undo; existing
titles and list membership are never edited. No reminder data leaves the Mac.

## Feature reference

| Feature | What it does |
| --- | --- |
| Three display sizes | Compact activity indicators, a small hover preview, and a full panel. Idle width follows the physical notch. |
| Music | Apple Music, Spotify, and Firefox YouTube/YouTube Music playback, metadata, seeking, and ±15-second jumps. Native players also support shuffle and repeat. Synchronised lyrics when the track's own file carries them (Apple Music), and the current line in the hover preview. |
| Shots | The screenshots macOS saved — newest first, with when it was taken, its pixel size and its file size. Click one to open it, the two-picture icon to copy the image itself, the eye for Quick Look, or drag the row out as a file; the header says how many were taken today and opens the folder. Reads the location `com.apple.screencapture` names (the Desktop unless you changed it), watches it while the section is open, and stays off until you turn it on. |
| Clipboard | Optional local history for copied text and images, with search, pinning, and one-click copy-back — plus paste-on-click into the app you came from, an open button on a row that is a single link, a real swatch on a row that is a hex colour, and Quick Look or drag-out for a picture. It is off by default and skips content marked concealed, transient, or auto-generated by the source app. |
| Downloads | Transfers in flight in `~/Downloads` and the ones that just landed: the file's final name, a bar, bytes, rate and time left when the browser reports a size. Chrome, Safari, Firefox, Edge and Opera partials are recognised by their suffix and clear themselves the moment the browser renames the file. A finished row opens the file in its own app, sends it with AirDrop, adds it to the Shelf, reveals it in Finder, or can be dismissed. No permission involved. |
| Mixer | A row per app that is making sound — icon, name, track, level, and a reset arrow once a row is off 100%. Per-app volume without an audio driver: an app at 100% is left exactly as macOS plays it; lowering one captures that app alone and renders it back at the level you set. Levels are remembered per app. Needs macOS 14.4. |
| Artwork and favourites | Apple Music album artwork and favourites, Spotify cover art from its own CDN, and YouTube thumbnails. Click artwork, the title, or the player label to open the native app or exact Firefox tab. |
| Live visualizer | Bars, Wave, or Dots driven by actual player audio, including Firefox. Firefox capture includes all audible tabs. Silence stays still. It can take its colour from the current album artwork, rejecting grey or washed-out covers so the accent still leads. |
| Volume and output | A volume slider and mute, plus an output control in the full panel that names the current device and opens a picker, with a gear that goes to Sound settings. |
| System HUD | Volume, mute, brightness, battery, and Bluetooth draw Island's own overlay instead of the stock bezel. Volume, mute, and brightness keys need Accessibility; battery and Bluetooth do not. Brightness applies to the built-in display; the overlay appears on the display whose island you are using. |
| Screen Watch | Shows a window you choose live in the panel — or frozen, as a snapshot copied to the clipboard and Shelf, with OCR on the current frame. Needs Screen Recording; frames are analysed in memory and never saved unless you take a snapshot. |
| Mirror | A live camera mirror in the panel with lighting and framing hints, QR and barcode detection, camera OCR, snapshots to the clipboard and Shelf, and a microphone level meter. Needs Camera and Microphone; nothing is recorded or sent anywhere. |
| Activity cards | Temporary cards for charging when Island HUDs are off, audio output changes, completed focus sessions, and meetings at your chosen lead time. |
| Focus | Three editable timer presets, pause/resume, completion sounds, and saved timer state. Music and timer indicators can appear together. |
| Calendar | The next three events with calendar colours, a countdown in the notch for events within the hour, and the next event in the hover preview — plus a one-line field in the header that creates an event, ranges included. Click an event to open that exact occurrence in Calendar; a configurable meeting alert can join a link when one exists. Birthdays start hidden; every calendar has a toggle. |
| Weather | Current conditions, the next four hours, and a three-day forecast for a city you choose. Temperature in the collapsed notch, precipitation chances, °C/°F, and a cached last reading when offline. |
| Reminders | The next incomplete tasks with today's tasks first, then older overdue work and upcoming or undated tasks. The list scrolls when there are more than three. Add one from the panel — trailing words become its due date: `tomorrow`, `tonight`, `friday`, `wednesday at 3pm`, `12 Dec`, `12/12` or `2026-12-12` — and one click ticks a task off, with five seconds of Undo if it was the wrong one. A clock on any row pushes it to In 2 hours, Tonight, Tomorrow morning or Next week — or clears its date. Island never edits an existing title or list beyond the date you ask it to write, and never completes anything you did not click. |
| File shelf | File shortcuts with thumbnails, newest first, multiple selection, Quick Look previews, AirDrop, and drag-and-drop. |
| Customization | Reorder or hide quick controls, hide tabs, adjust panel widths, choose accents, and configure gestures, haptics, and animation timing. The menu bar icon can be hidden without losing the panel. |
| Launch at login | Opens Island when you log in, through a login item you can also remove from System Settings → General → Login Items. |

## Limitations

Island does not show Focus mode changes: macOS exposes the state only through Full Disk Access or
private DND APIs, and Island asks for neither. Island also does not mirror other apps'
notifications, place widgets on the lock screen, or edit events already in your calendar — the
only calendar write is a new event you type into the quick-add field yourself. Spotify favourites
are not supported; its album artwork is. Where a player cannot do something, Island says so
rather than pretending.
