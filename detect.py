"""Select the newest stable Standard or OneUI archive. Never run upstream code."""
import json, re, sys
from pathlib import Path

pattern = re.compile(r'Turnip[-_]v?(\d+\.\d+\.\d+)[-_]R(\d+)(?:[-_](OneUI))?\.zip', re.I | re.ASCII)
def select(releases, variant="OneUI"):
    if variant not in ("Standard", "OneUI"):
        raise ValueError("Unknown variant")
    matches = []
    for r in releases:
        if r['draft'] or r['prerelease']:
            continue
        for a in r['assets']:
            m = pattern.fullmatch(a['name'])
            if m and bool(m[3]) == (variant == "OneUI") and a['state'] == 'uploaded':
                matches.append((r['published_at'], a['id'], m, a))
    if not matches:
        raise SystemExit(f'No stable {variant} archive found. Check upstream naming.')
    _, aid, m, asset = max(matches)
    version = m[1] + '-R' + m[2]
    digest = (asset.get('digest') or '').removeprefix('sha256:')
    url = asset['browser_download_url']
    if not re.fullmatch('[a-f0-9]{64}', digest) or not re.fullmatch(
            r'https://github\.com/StevenMXZ/Adreno-Tools-Drivers/releases/download/[\w.%-]+/' + re.escape(asset['name']), url):
        raise SystemExit('Unexpected source or missing SHA-256')
    return dict(version=version, digest=digest, url=url, tag=f'{variant.lower()}-{version}-{int(aid)}',
                package=f'a{int(aid)}')

if __name__ == '__main__':
    info = select(json.loads(Path(sys.argv[1]).read_text()), sys.argv[2] if len(sys.argv) > 2 else "OneUI")
    print('\n'.join(f'{k}={v}' for k,v in info.items()))
