"""Check the application sources, package pins and storyboard before building."""
import re, json, plistlib, struct, xml.etree.ElementTree as ET
from pathlib import Path

root = Path(__file__).resolve().parents[2]
app = root / 'Mos'
project = root / 'Mos.xcodeproj'
info = plistlib.loads((app / 'Info.plist').read_bytes())
assert not any(k.startswith('SU') for k in info), "Found an updater key"
pbx = (project / 'project.pbxproj').read_text()
assert 'Sparkle' not in pbx and 'com.yaa668.lumamos;' in pbx
pins = json.loads((project / 'project.xcworkspace/xcshareddata/swiftpm/Package.resolved').read_text())
assert {i['identity']:i['state']['revision'] for i in pins['pins']} == {
 'permissionflow': '65434c9ae04dba97cf52c1dffbe3e4e62b547c82',
 'vortex': '9d9d9016ceace579455f01f8e0bd59facae7d252'}
board = ET.parse(app / 'Base.lproj/Main.storyboard')
ids = {x.get('id') for x in board.iter() if x.get('id')}
for element in board.iter():
    for key in ['destination','firstItem','secondItem']:
        if key in element.attrib:
            assert element.get(key) in ids, element.attrib
tabs = [x.get('identifier') for x in board.findall('.//tabViewController/tabViewItems/tabViewItem')]
assert tabs == ['general','scrolling','buttons','application','about'], tabs
assert len(board.findall('.//tabViewController/connections/segue')) == len(tabs)
for catalog in app.rglob('*.xcstrings'):
    data = json.loads(catalog.read_text())
    assert data['strings'] and not re.search(r'Check for updates|Donate via PayPal|Check on app start', catalog.read_text())
for folder in ['AppIcon.appiconset','AppStatusBarIcon.imageset']:
    assets = app / 'Assets.xcassets' / folder
    for item in json.loads((assets/'Contents.json').read_text())['images']:
        if 'filename' not in item:
            continue
        side = int(item.get('size','16x16').split('x')[0]) * int(item['scale'][0])
        assert struct.unpack('>II',(assets/item['filename']).read_bytes()[16:24]) == (side,side)
sources = [f for parent in [app, root/'MosOnboardingExtras'] for f in parent.rglob('*.swift')]
for src in sources:
    for i,line in enumerate(src.read_text().splitlines(),1):
        if line.lstrip().startswith('//'):
            continue
        if line.strip() in ('https://github.com/Caldis/Mos/tree/4.4.1','CC BY-NC 4.0 · https://creativecommons.org/licenses/by-nc/4.0/'):
            continue
        if re.search(r'https?://|URLSession|URLRequest|NSURLConnection|WKWebView|import (Sparkle|Network)\b|NWConnection|NWListener|UpdateManager|checkOnAppStart|includingBetaVersion|appcast\.xml|\b(socket|connect|getaddrinfo)\s*\(',line):
            raise SystemExit(f'Review network call or URL at {src}:{i}')
print(f'PASS: {len(sources)} Swift sources, app metadata, dependency pins, artwork, catalogs and {len(tabs)} preference tabs')
