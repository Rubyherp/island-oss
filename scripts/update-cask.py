"""Update the Homebrew cask only for a verified, newer stable DMG."""

import hashlib
import re
import sys
from pathlib import Path


def update(tag, assets, cask):
    if not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
        raise ValueError("Expected a stable vX.Y.Z tag")
    version = tag[1:]
    sums = (assets / "SHA256SUMS").read_text().splitlines()
    entries = [line.split() for line in sums if line.split()[-1:] == ["Island.dmg"]]
    digest = hashlib.sha256((assets / "Island.dmg").read_bytes()).hexdigest()
    if entries != [[digest, "Island.dmg"]]:
        raise ValueError("Missing, duplicate or mismatched Island.dmg checksum")

    text = cask.read_text()
    pattern = r'^  version "([0-9]+\.[0-9]+\.[0-9]+)"\n  sha256 "([0-9a-f]{64})"$'
    [(current, checksum)] = re.findall(pattern, text, re.MULTILINE)
    if version == current:
        if digest != checksum:
            raise ValueError("Published DMG changed for the same version")
        print(f"Cask is current at {tag}")
        return
    if tuple(map(int, version.split("."))) < tuple(map(int, current.split("."))):
        raise ValueError("Refusing to downgrade the cask")
    replacement = f'  version "{version}"\n  sha256 "{digest}"'
    cask.write_text(re.sub(pattern, replacement, text, flags=re.MULTILINE))
    print(f"Updated cask from {current} to {version}")


if __name__ == "__main__":
    update(sys.argv[1], Path(sys.argv[2]), Path("Casks/island.rb"))
