import hashlib
from pathlib import Path
import sys

assert len(sys.argv) == 2 and __debug__
src = Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(src).hexdigest() == "12406375345515f6210c99e456839c01a25f9fd44cebd920e6c8c9c7c90676ca"
lines = [line for line in src.splitlines(keepends=True) if line.startswith(b"row ")]
assert len(lines) == 192209
rows = []
for i, line in enumerate(lines):
    idx, ord, core, centers, q, overlap, sq, pe = map(int, line.split()[1:])
    assert idx == i and q == 2 and overlap in (0, 2) and 0 <= pe <= sq <= 3003
    assert (overlap == 0 and sq <= 1716) or (overlap == 2 and sq == 3003)
    rows.append((line, overlap, sq, pe))
assert sum(a[2] for a in rows) == 266999055
assert sum(a[3] for a in rows) == 82696404


def split(r, name, blocks, expected):
    max_vals = [0] * 4
    f = 0
    for j in range(blocks):
        a, z = j * len(r) // blocks, (j + 1) * len(r) // blocks
        assert f == a < z
        f = z
        pack = r[a:z]
        val = (len(pack), sum(x[3] > 0 for x in pack), sum(x[2] for x in pack), sum(x[3] for x in pack))
        max_vals = list(map(max, zip(max_vals, val)))
        print(name, j, a, z, *val, hashlib.sha256(b"".join(x[0] for x in pack)).hexdigest())
    assert f == len(r) and tuple(max_vals[i] for i in (0,1,3)) == expected
    print("max", name, blocks, *max_vals)


print("scope block first stop rows active_pentagon post_square post_pentagon row_sha256")
split(rows, "all128", 128, (1502,1446,957201))
split([a for a in rows if a[1] == 0], "disjoint128", 128, (1185,1132,560606))
split([a for a in rows if a[1] == 2], "shared64", 64, (635,611,702169))
