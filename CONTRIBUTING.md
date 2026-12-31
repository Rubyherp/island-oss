# Contributing to Island

Thanks for your interest in contributing to Island.

## Reporting bugs and suggesting changes

- Open a [bug report](.github/ISSUE_TEMPLATE/bug.yml) with your Island version (**Settings → About**),
  macOS version, display setup, and reproduction steps. Attaching a report saved from
  **Settings → Diagnostics** helps diagnose state and permission issues.
- For larger feature ideas or architectural changes, open an issue first to discuss the approach
  before writing a lot of code.
- **Do not report security vulnerabilities in public issues.** Follow [SECURITY.md](SECURITY.md) instead.

## Development setup

Island is a native Swift, SwiftUI, and AppKit app with no third-party dependencies.
See [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md) for build requirements and local setup, and
[docs/CI.md](docs/CI.md) for the CI checks.

## Submitting pull requests

1. Keep changes focused on a single fix or feature.
2. Run the CI gate locally from the repository root before opening a pull request:

   ```sh
   ./scripts/test-all.sh
   ./scripts/check-version.sh
   ```

   If your change touches `Browser/` or Firefox media integration, also run the Firefox checks
   listed in [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md).
3. Build and test the app (`./scripts/build.sh && open build/Island.app`) on the surface your
   change affects (built-in notch display, external display, permissions, or audio).
4. Include a screenshot or short recording for visual or layout changes.
5. Leave `version.env`, release tags, and branding assets unchanged unless your pull request
   specifically targets them.

## Licensing and branding

Island’s software and documentation are licensed under the
[GNU General Public License, version 3 only](LICENSE) (`GPL-3.0-only`). By submitting a
contribution, you confirm that you have the right to contribute it and agree to license it
under `GPL-3.0-only`.

The Island name and floating-island logo are reserved separately; see [BRANDING.md](BRANDING.md)
before redistributing modified builds. Significant contributors are credited in [AUTHORS.md](AUTHORS.md).
