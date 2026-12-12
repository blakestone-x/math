#!/usr/bin/env python3
"""Extract one byte-preserving, independently checked input from verified pack 64."""
from hashlib import sha256
from pathlib import Path
import sys

if len(sys.argv) != 3:
    sys.exit("usage: freeze_block518.py packed-checked-final fresh-output-directory")
src, out = map(Path, sys.argv[1:])
expected = {
    "pack-64-rows.txt": "ff9121928c2579141575a958311b3101a6345f6acc52d6243b1155749fed7ce1",
    "pack-64-cores.txt": "3d1aba37e66d23ae5c55f50448693097dfc3d4d1cd94b0772292cb2796325a08",
    "logical-518-hex-final.txt": "1f9f8a84c94811dfd9e4561c214f02a8356b4d82f1e709cf2721c1d7e08566ba",
    "pack-64-hex-final.txt": "fbf70b9dd47423ad09efdf3b422d260719c7ea701c93867a24b80ec81596d25f",
}
data = {f: (src / f).read_bytes() for f in expected}
assert all(sha256(data[f]).hexdigest() == h for f, h in expected.items())
v = data["logical-518-hex-final.txt"]
pv = data["pack-64-hex-final.txt"]
assert pv.count(v) == 1
lines = v.splitlines(keepends=True)
assert len(lines) == 116
assert lines[-2] == b"logical 518 rows 114 active 101 square 1255254 post 62153 old 58571 pure 1234 direct 2348 direct-active 77 max-direct 490\n"
assert lines[-1].split()[2:5] == [b"a7fc7f9032a2db40", b"fbc1690225a8d387", b"56dc0cdd8c66c9e5"]
tokens = [line.split() for line in lines[:-2]]
assert all(len(t) == 11 and t[0] == b"row" for t in tokens)
wanted = [int(t[1]) for t in tokens]
assert wanted == sorted(set(wanted)) and len(wanted) == 114
rows = data["pack-64-rows.txt"].splitlines(keepends=True)
ids = [int(r.split()[1]) for r in rows]
a = ids.index(wanted[0])
chosen = rows[a:a + len(wanted)]
assert ids[a:a + len(wanted)] == wanted and len(chosen) == 114
assert all(p == t[:5] + [b"1", b"1"] + t[5:7] for p, t in zip(map(bytes.split, chosen), tokens))
gids = {int(t[3]) for t in tokens}
all_cores = data["pack-64-cores.txt"].splitlines(keepends=True)
part = [r for r in all_cores if int(r.split()[2]) in gids]
assert len(gids) == len(part) == 7
assert {int(r.split()[2]) for r in part} == gids
outputs = {
    "block518-rows.txt": (b"".join(chosen), "9eb7ec4a151122ca73c9bd8ebf94f531d983f09b06770e65877c36492f8540a0"),
    "block518-cores.txt": (b"".join(part), "60c66514123eb6fe3ef02c96b311746fee42fbbf31a581d2911b7466e2c83bac"),
    "block518-projected-receipt.txt": (v, expected["logical-518-hex-final.txt"]),
}
out.mkdir(exist_ok=False)
for f, (b, h) in sorted(outputs.items()):
    assert sha256(b).hexdigest() == h
    (out / f).write_bytes(b)
    print(h, f)
print(f"pack rows [{a},{a+len(chosen)}), first/last exact-one IDs {wanted[0]} {wanted[-1]}, core IDs {sorted(gids)}")
