import hashlib
from pathlib import Path
import sys

assert len(sys.argv) == 2
src = Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(src).hexdigest() == "5f5f90703a63b6fb7955d53e4c4f6ee5e2cb0cd69e0729dcb56a55f52929c270"
rows = [line for line in src.splitlines(keepends=True) if line.startswith(b"row ")]
assert len(rows) == 57448
counts = []
for idx, line in enumerate(rows):
    t, order, core, pair, q, sq, p, old, pure, direct = map(int, line.split()[1:-1])
    assert idx == t and q == 3 and 0 <= p <= sq <= 462 and p == old + pure + direct
    counts.append((p != 0, p, old, pure, direct != 0, direct))
assert tuple(map(sum, zip(*counts))) == (44096, 3018216, 1608724, 307970, 32779, 1101522)
print("block start stop rows active_post post old pure active_direct direct row_sha256")
maximum = [0] * 7
for i in range(32):
    a, b = i * len(rows) // 32, (i + 1) * len(rows) // 32
    fields = (b - a, *map(sum, zip(*counts[a:b])))
    maximum = list(map(max, zip(maximum, fields)))
    print(i, a, b, *fields, hashlib.sha256(b"".join(rows[a:b])).hexdigest())
assert maximum[0] == 1796 and maximum[1] == 1480 and maximum[2] == 147534 and maximum[-1] == 51473
print("maximum", *maximum)
