#!/usr/bin/env python3
"""Delete Actions cache entries on one ref that a newer entry of the same family replaced.

A family is the cache key with trailing hexadecimal chunks removed, which is how a Rust
cache names the hashes it appends. The newest entry of each family is kept.
"""

import os
import subprocess
import sys


def family(key: str) -> str:
    parts = key.split("-")
    while parts and len(parts[-1]) >= 8 and all(c in "0123456789abcdef" for c in parts[-1]):
        parts.pop()
    return "-".join(parts) or key


def main() -> int:
    path = os.path.join(os.environ["RUNNER_TEMP"], "caches.tsv")
    rows: list[tuple[int, str, str]] = []
    with open(path, encoding="utf-8") as handle:
        for line in handle:
            line = line.rstrip("\n")
            if not line:
                continue
            cache_id, key, created = line.split("\t", 2)
            rows.append((int(cache_id), key, created))

    newest: dict[str, tuple[int, str]] = {}
    for cache_id, key, created in rows:
        name = family(key)
        current = newest.get(name)
        if current is None or created > current[1]:
            newest[name] = (cache_id, created)

    repo = os.environ["GITHUB_REPOSITORY"]
    deleted = 0
    for cache_id, key, _created in rows:
        if cache_id == newest[family(key)][0]:
            continue
        print(f"delete {cache_id} {key}")
        subprocess.run(
            ["gh", "api", "-X", "DELETE", f"/repos/{repo}/actions/caches/{cache_id}"],
            check=False,
        )
        deleted += 1
    noun = "entry" if deleted == 1 else "entries"
    print(f"pruned {deleted} replaced cache {noun}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
