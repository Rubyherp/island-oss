# Security

## Reporting a problem

Use GitHub’s private vulnerability reporting option in the Security tab when available.
If you cannot see it, ask @Rubyherp for a private contact channel without posting sensitive
details or reproduction steps in a public issue. Fixes target the latest version.

## Permissions and data

Island runs outside the App Sandbox. Optional features use Accessibility for media keys and
paste actions, Apple Events for media controls, Camera for Mirror, Microphone for its level
meter, Screen Recording for Screen Watch, and audio capture for the visualizer and mixer.
Calendar and Reminders access lets Island display events and tasks, create events and tasks,
complete reminders and change due dates. Clipboard history is optional and stored locally.

Weather sends city search text to Open-Meteo for lookup and city coordinates for forecasts.
Island checks GitHub for releases and can load artwork from Spotify and YouTube.
YouTube thumbnail requests include the video ID. See the [README](README.md) for details.

## Downloads

Check release downloads against SHA256SUMS. Ad-hoc signing does not establish publisher
identity. See the [release guide](docs/RELEASE.md) for signing and notarization details.
