# Security

## Supported versions

Security fixes target the latest published release on `main`. Earlier releases do not receive
backports.

## Reporting a vulnerability

Please do not open a public issue or pull request with vulnerability details, reproduction
steps, or sensitive diagnostic logs.

1. Use [GitHub’s private vulnerability reporting form](https://github.com/Rubyherp/island-oss/security/advisories/new)
   in the **Security** tab when available.
2. If you cannot access private vulnerability reporting, open a minimal issue asking `@Rubyherp`
   for a private channel without including exploit or reproduction details.

When reporting a vulnerability, include:

- The Island version (**Settings → About**) and macOS version.
- Steps to reproduce or a minimal proof of concept.
- The affected component and your assessment of impact.
- Any suggested fix or mitigation, if you have one.

Maintainers aim to acknowledge private reports within 7 days and coordinate a fix before public
disclosure. Let us know if you would like credit in the advisory and release notes.

## Permissions and data

Island runs outside the App Sandbox. Optional features use Accessibility for media keys and
paste actions, Apple Events for media controls, Camera for Mirror, Microphone for its level
meter, Screen Recording for Screen Watch, and audio capture for the visualizer and mixer.
Calendar and Reminders access lets Island display events and tasks, create events and tasks,
complete reminders and change due dates. Clipboard history is optional and stored locally.

Weather sends city search text to Open-Meteo for lookup and city coordinates for forecasts.
Island checks GitHub for releases and can load artwork from Spotify and YouTube.
YouTube thumbnail requests include the video ID. See the [README](README.md) for details.

## Verifying downloads

Check release downloads against `SHA256SUMS` from the same GitHub Release before opening them.
CI builds on public releases also include GitHub build provenance attestations (`gh attestation verify`).
Ad-hoc signing does not establish publisher identity and current releases are not notarized by Apple;
see [Apple’s guidance](https://support.apple.com/en-us/102445) and the
[release guide](docs/RELEASE.md) for signing and notarization details.
