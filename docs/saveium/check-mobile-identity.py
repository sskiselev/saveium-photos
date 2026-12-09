"""Static Saveium identifier and resource consistency check (no mobile SDK needed)."""
from pathlib import Path
import json
import plistlib
import struct
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
ANDROID = ROOT / "mobile/android/app"
IOS = ROOT / "mobile/ios"
NS = "{http://schemas.android.com/apk/res/android}"
APP_ID = "com.saveium.photos"
SCHEME = "saveiumphotos"

gradle = (ANDROID / "build.gradle").read_text()
assert f'applicationId "{APP_ID}"' in gradle
assert '"app_name", "Saveium Photos"' in gradle
manifest = ET.parse(ANDROID / "src/main/AndroidManifest.xml")
assert manifest.getroot().find("application").get(NS + "label") == "@string/app_name"
debug_manifest = ET.parse(ANDROID / "src/debug/AndroidManifest.xml")
for application in debug_manifest.iter("application"):
    assert application.get(NS + "label") in (None, "@string/app_name"), "Debug manifest must inherit Saveium branding"
schemes = {element.get(NS + "scheme") for element in manifest.iter("data")}
assert APP_ID in schemes and SCHEME in schemes
assert "immich" not in schemes and "app.immich" not in schemes
assert not any(element.get(NS + "host") == "my.immich.app" for element in manifest.iter("data"))

signing = (IOS / "Signing.xcconfig").read_text()
assert f'IMMICH_BUNDLE_ID_PROD = {APP_ID}' in signing
assert f'IMMICH_GROUP_ID = group.{APP_ID}' in signing
assert "2W7AC6T8T5" not in signing
with (IOS / "Runner/Info.plist").open("rb") as file:
    info = plistlib.load(file)
assert info["CFBundleDisplayName"] == "Saveium Photos"
assert {f"{APP_ID}.background.refreshUpload", f"{APP_ID}.background.processingUpload"} == set(info["BGTaskSchedulerPermittedIdentifiers"])
assert SCHEME in {scheme for entry in info["CFBundleURLTypes"] for scheme in entry["CFBundleURLSchemes"]}
for name in ["Runner.entitlements", "RunnerProfile.entitlements"]:
    with (IOS / "Runner" / name).open("rb") as file:
        entitlements = plistlib.load(file)
    assert "com.apple.developer.associated-domains" not in entitlements
    assert entitlements["com.apple.security.application-groups"] == ["$(CUSTOM_GROUP_ID)"]

for path in [ROOT / "server/src/constants.ts", ROOT / "mobile/lib/services/oauth.service.dart"]:
    assert f"{APP_ID}:///oauth-callback" in path.read_text()
icons = IOS / "Runner/Assets.xcassets/AppIcon.appiconset"
for icon in json.loads((icons / "Contents.json").read_text())["images"]:
    path = icons / icon["filename"] if "filename" in icon else None
    if path:
        data = path.read_bytes()
        assert data[:8] == b"\x89PNG\r\n\x1a\n"
        width, height = struct.unpack(">II", data[16:24])
        assert width == height and data[25] == 2  # RGB, no alpha for Apple icons
for density in ["mdpi", "hdpi", "xhdpi", "xxhdpi", "xxxhdpi"]:
    path = ANDROID / f"src/main/res/mipmap-{density}/ic_launcher.png"
    assert path.read_bytes()[:8] == b"\x89PNG\r\n\x1a\n"
print("Saveium mobile identity, callbacks, entitlements, and launcher assets: PASS")
