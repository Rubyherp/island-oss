# Releasing Island

Two kinds of build, one script.

```sh
./scripts/build.sh                 # local: fast, signed for this Mac
./scripts/release.sh 1.13.0        # release: bump, test, sign, notarize
```

## What makes a build "real"

A downloaded app is judged by three things macOS checks, in order:

| Check | What it answers | Island today |
|---|---|---|
| **Signature** | Is this binary intact, and who signed it? | `Island Local Signing`, a self-signed certificate in the login keychain |
| **Hardened runtime** | May this process be tampered with at runtime? | on in release builds, off locally |
| **Notarization** | Has Apple scanned this exact binary? | **not yet** — needs a Developer ID |

The first is what keeps your permissions. macOS remembers a Privacy grant against the app's
*designated requirement*, not its name. Signed with a stable certificate, that requirement is
`identifier "local.island.desktop" and certificate leaf = H"…"` — the same across every rebuild,
so Calendar, Reminders and Automation keep working after you rebuild. Ad-hoc signing puts the
binary hash in the requirement instead, and every build silently loses its grants.

Verify any bundle with:

```sh
./scripts/verify-signing.sh build/Island.app
```

## One-time setup for notarization

Needs an [Apple Developer Program](https://developer.apple.com/programs/) membership (paid,
individual is fine).

1. **Create the certificate.** Xcode → Settings → Accounts → your team → Manage Certificates →
   **+** → *Developer ID Application*. Or in the developer portal: Certificates → **+** →
   Developer ID Application, then double-click the downloaded `.cer`.
2. **Check it landed:**

   ```sh
   security find-identity -v -p codesigning
   # "Developer ID Application: Your Name (TEAMID)"
   ```

3. **Store a notary credential.** An app-specific password from
   [appleid.apple.com](https://appleid.apple.com) → Sign-In and Security → App-Specific Passwords:

   ```sh
   xcrun notarytool store-credentials island-notary \
       --apple-id "you@example.com" \
       --team-id "TEAMID" \
       --password "abcd-efgh-ijkl-mnop"
   ```

   That writes to the login keychain; nothing secret goes in this repo.

4. **Release:**

   ```sh
   ISLAND_SIGN_ID="Developer ID Application: Your Name (TEAMID)" ./scripts/release.sh 1.13.0
   ```

   `release.sh` finds the Developer ID by itself once it exists, so the variable is only needed
   to pick between several.

## What each script does

- **`build.sh`** — compiles, writes the `Info.plist`, signs. `ISLAND_BUILD_MODE=release` switches
  to the Developer ID path: hardened runtime, `Resources/Island.entitlements`, a secure timestamp,
  and a hard failure instead of quietly falling back to the local certificate.
- **`notarize.sh`** — refuses anything that is not Developer ID signed or is missing the Apple
  Events entitlement, zips, submits with `notarytool --wait`, staples the ticket, then asks
  Gatekeeper.
- **`verify-signing.sh`** — reads the bundle and prints what macOS sees: validity, bundle id,
  authority, team, hardened runtime, the designated requirement, entitlements, Gatekeeper verdict.
  `--find-developer-id` prints the identity if one exists.
- **`release.sh`** — bumps `version.env`, promotes the changelog, runs both test suites, then
  builds and notarizes when it can and says plainly when it cannot.

## Why the entitlement file matters

The hardened runtime blocks a process from scripting another app. Island reads the current track
and sends play/pause/next to Music and Spotify, so a notarized build declares
`com.apple.security.automation.apple-events` in `Resources/Island.entitlements`. Local builds skip
the hardened runtime entirely, which is why they don't need it — and why a local build behaves the
same whether or not the entitlement is present.

## Known limits

- **Moving to Developer ID resets grants once.** TCC keys on the certificate, so the first
  Developer ID build prompts for Calendar, Reminders and Automation again. After that they stick.
- **`local.island.desktop` stays.** Changing the bundle id would reset every preference *and*
  every grant; it is unique and stable, so it is not worth the churn.
- **Notarized, not App Store.** No sandbox, so the app can build the private aggregate device the
  Mixer uses. Distribution is direct download, like Vorssaint's.

## Publishing the download

Push a version tag from the reviewed release commit. For example, once
`version.env`, README and CHANGELOG all say 1.15.0 on main, push the matching tag.

```sh
git tag -a v1.15.0 -m "Island 1.15.0"
git push origin v1.15.0
```

The Release workflow tests the tagged commit, builds the app and uploads
`Island.dmg`, `Island-<version>.zip` and `SHA256SUMS` to a **draft** GitHub Release.
GitHub attests both downloads except in private, individually owned repositories. Open the draft in GitHub Releases,
check the notes and downloads, then click **Publish release**. Reruns refresh drafts and
skip already-published releases without modifying published assets. The CI build is ad-hoc signed and unnotarized.

For a local build, run `./scripts/build.sh /private/tmp/island-release/Island.app`
from a clean checkout of the tag. Run `./scripts/publish.sh` to preview the packages
or `./scripts/publish.sh --publish` to upload them. Replacing a draft's files locally
changes their checksums and the CI attestations only cover the original files.

**Homebrew cask.** Publishing a stable release triggers [Update Homebrew cask](../.github/workflows/cask.yml).
It reads GitHub’s latest stable release, verifies the downloaded `Island.dmg` against
`SHA256SUMS`, and updates the version and checksum in `Casks/island.rb`. The GitHub Actions
bot opens a pull request against `main` and links it in the workflow summary.
Reruns reuse the open pull request for the same version. If GitHub prompts you,
select **Approve workflows to run** on the pull request. Review the diff and merge
after CI passes to make the update available through Homebrew.
Drafts and prereleases do not trigger updates. A changed checksum for the same
version or a downgrade fails the run. Publish a new version for a changed DMG.

If release assets were missing, upload them and
run `gh workflow run cask.yml --ref main` to retry. An up-to-date cask makes no commit.

**Notarization gate.** With a Developer ID in the keychain the release is notarized and the
download opens normally. Without one, `publish.sh` and CI still package an ad-hoc signed,
unnotarized build, and the generated release notes direct downloaders to verify `SHA256SUMS`
and follow [Apple’s guidance for opening an app from an unidentified developer](https://support.apple.com/en-us/102445)
(System Settings → Privacy & Security → **Open Anyway** after inspecting the download) rather
than stripping Gatekeeper quarantine attributes in Terminal.

## Update checks

Island asks `api.github.com/repos/Rubyherp/island-oss/releases/latest` once a day, and on demand from
the menu bar (**Check for Updates…**) or Settings → About. The request carries only the user agent
`Island/<version>`; nothing about the Mac is sent. Drafts and prereleases are ignored, so a beta
tag never lands on a stable build.

Turn off update checks in Settings → About. Until a public release is available, an
unauthenticated request can return HTTP 404 and Island cannot verify the installed version.
Weather sends city search text and forecast coordinates to Open-Meteo. Artwork requests
go to Spotify or YouTube.
