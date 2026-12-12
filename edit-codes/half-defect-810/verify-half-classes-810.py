#!/usr/bin/env python3
"""Check that fresh half-word presentations reproduce exactly the archived classes."""
from itertools import permutations
from pathlib import Path
import sys

PERMS = tuple(permutations(range(4)))
TRANS = tuple(tuple(sum(p[(x >> j) & 3] << j for j in range(0, 12, 2))
                    for x in range(4096)) for p in PERMS)

def rows(path):
    for line in Path(path).read_text().splitlines():
        if not line.startswith("HALF:"):
            continue
        vals = tuple(map(int, line.split()[1:]))
        if len(vals) != 9 or len(set(vals)) != 9 or not all(0 <= x < 4096 for x in vals):
            raise ValueError(line)
        yield vals

def key(vals):
    return min(tuple(sorted(t[v] for v in vals)) for t in TRANS)

fresh, archived = list(rows(sys.argv[1])), list(rows(sys.argv[2]))
assert len(fresh) == 937 and len(archived) == 32
new_keys, old_keys = set(map(key, fresh)), set(map(key, archived))
assert new_keys == old_keys and len(old_keys) == 32
print("937 presentations give exactly the 32 archived alphabet/row classes.")
