"""Verify the approved original SVG artwork and all 120 icon contours."""
from pathlib import Path
import hashlib
import xml.etree.ElementTree as ET

assets = Path(__file__).resolve().parents[2] / "mobile/assets"
expected = {
    "saveium-icons.svg": "0ae5b8066a397e550fc190f4c7856b42f0bcf81b84b6e3051c2db63eba5c8bd2",
    "saveium-v2-3-wordmark-light.svg": "95b3cfacd4f25fd6688e1ca62f2afe9557b7f779c961697912172b11437cb723",
    "saveium-v2-3-wordmark-metal.svg": "06c7789fae0c5d11a875c854a5c04508ab02ae6f71dbd270780b7d5235ebcc06",
    "saveium-v2-3-wordmark-mono.svg": "00583a0f39272e7bbadb5e1802a95494094c35ae58e62912ee7a8aa18acc5bcd",
    "saveium-v2-3-e-metal.svg": "d5482b8f74ce567366fb65e6b1469f5a20cfb0634da77f86a0095b74a85f9df5",
}
for name, digest in expected.items():
    assert hashlib.sha256((assets / name).read_bytes()).hexdigest() == digest, name
sprite = ET.parse(assets / "saveium-icons.svg").getroot()
ids = {s.attrib["id"] for s in sprite}
assert len(sprite) == len(ids) == 120
for symbol in sprite:
    path = assets / ("saveium-icon-" + symbol.attrib["id"][3:] + ".svg")
    icon = ET.parse(path).getroot()
    assert icon.attrib["viewBox"] == symbol.attrib["viewBox"] == "0 0 24 24", path
    assert [ET.tostring(x) for x in icon] == [ET.tostring(x) for x in symbol], path
assert len(list(assets.glob("saveium-icon-*.svg"))) == 120
print("SAVEIUM artwork: 5 original SHA-256 hashes and 120 SVG contours verified")
