"""Collect notices from the Mesa revision identified by the driver archive."""
import json
import re
import sys
import tarfile
from pathlib import Path

directory = Path("assets/licenses")
description = json.loads((directory / "upstream-meta.json").read_text())["description"]
rev = re.fullmatch(r"Mesa ([a-fA-F0-9]{40})", description.strip())
if not rev:
    sys.exit("Unknown Mesa revision. Review the upstream package.")
sha = rev[1].lower()
if len(sys.argv) == 1:
    print(sha)
    sys.exit()

texts = {}
headers = set()
with tarfile.open(sys.argv[1], "r|gz") as archive:
    for entry in archive:
        if not entry.isfile():
            continue
        root, _, path = entry.name.partition("/")
        if not root.endswith(sha):
            sys.exit("Unexpected Mesa archive root")
        if path.startswith("licenses/") or path == "docs/license.rst" or Path(path).stem.upper() in ("LICENSE", "COPYING", "NOTICE"):
            texts[path] = archive.extractfile(entry).read().decode(errors="replace")
        elif path.startswith(("src/", "include/")):
            data = archive.extractfile(entry).read(65536)
            if b"\0" in data:
                continue
            source = data.decode(errors="replace")
            for block in re.findall(r"/\*.*?\*/|(?:^[ \t]*(?://|#|--)[^\n]*\n)+", source, re.S | re.M):
                if re.search(r"copyright|SPDX-FileCopyrightText|permission is hereby granted", block, re.I):
                    headers.add(block.strip())
if not {"licenses/MIT", "licenses/exceptions/Linux-Syscall-Note"} <= texts.keys() or not headers:
    sys.exit("Missing Mesa notices")
with (directory / "mesa.txt").open("w") as out:
    print("Mesa source reference: https://gitlab.freedesktop.org/mesa/mesa/-/tree/" + sha, file=out)
    print("Source tree notices, including components that may not be linked.", file=out)
    for name, body in sorted(texts.items()):
        print("\n---", name, "---\n", body, file=out)
    print("\nSource header notices (deduplicated)\n", file=out)
    print("\n\n".join(sorted(headers)), file=out)
