"""Fail on known restricted FUTO integration markers in mobile dependency inputs."""

import argparse
import json
from pathlib import Path
import re
from urllib.parse import unquote, urljoin, urlparse

ROOT = Path(__file__).resolve().parents[2]
LOCKS = (
    "mobile/pubspec.lock",
    "mobile/packages/ui/pubspec.lock",
    "mobile/ios/Podfile.lock",
    "native/Cargo.lock",
)
MARKERS = re.compile(r"@?futo-org|backups-orchestrator|restic-wrapper|restic-proxy|source first license", re.I)


def check_file(path: Path) -> None:
    match = MARKERS.search(path.read_text(encoding="utf-8", errors="replace"))
    if match:
        raise SystemExit(f"Restricted dependency marker {match.group(0)!r}: {path}")


def check_installed() -> None:
    config = ROOT / "mobile/.dart_tool/package_config.json"
    check_file(config)
    packages = json.loads(config.read_text(encoding="utf-8"))["packages"]
    missing = []
    for package in packages:
        uri = urlparse(urljoin(config.as_uri(), package["rootUri"]))
        if uri.scheme != "file":
            raise SystemExit(f"Unexpected package root URI for {package['name']}: {uri.scheme}")
        directory = Path(unquote(uri.path))
        if not directory.is_dir():
            raise SystemExit(f"Missing installed package: {package['name']}")
        notices = sorted({p for pattern in ("LICENSE*", "COPYING*", "NOTICE*") for p in directory.glob(pattern) if p.is_file()})
        if not notices:
            missing.append(package["name"])
        for path in notices:
            check_file(path)
    print(f"Scanned {len(packages)} installed Dart/Flutter packages; no known restricted markers.")
    print(f"Packages without a top-level license/notice ({len(missing)}): {', '.join(missing)}")
    print("This is a restricted-component gate, not a complete platform license inventory.")


parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--installed", action="store_true", help="Also scan resolved Flutter packages after pub get")
args = parser.parse_args()
for relative_path in LOCKS:
    check_file(ROOT / relative_path)
print(f"Checked {len(LOCKS)} Flutter/Pod/Rust lockfiles; no known restricted markers.")
if args.installed:
    check_installed()
