# Continuous integration

Run the same checks as the GitHub Actions gate from the repository root on macOS.

```sh
./scripts/test-all.sh
./scripts/check-version.sh
```

Use Xcode 27 for the SDK declarations in FocusAudio.swift. The layout tests need a logged-in
desktop session. The gate runs on pull requests and pushes to main. It checks the shipping
configuration and runs the Swift suites. See the [README](../README.md) for Firefox checks.

Scorecard runs on pushes to main and weekly. Its report uploads to GitHub Code Scanning and
stays in Actions for five days.
The [release workflow](RELEASE.md) builds a draft when a version tag is pushed.
