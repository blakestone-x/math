from fractions import Fraction
from pathlib import Path
from collections import Counter
import hashlib

def rows(path):
    return [tuple(map(int, line.split())) for line in Path(path).read_text().splitlines()]

def h(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()

raw = Path("profile6.raw").read_text().splitlines()
joint, score = [], []
for line in raw:
    tag, *parts = line.split()
    if tag in ("PROFILE", "HIST"):
        args = list(map(int, parts))
        n = args[-1]
        assert n > 0 and n % 2 == 0
        (joint if tag == "PROFILE" else score).append(tuple(args + [n // 2]))
assert joint == rows("profiles.tsv")
assert score == rows("scores.tsv")
assert len(joint) == 1012 and len(score) == 32
assert [row[0] for row in score] == list(range(4, 36))
assert sum(n for _, n, _ in score) == 159252480
assert Fraction(sum(s * n for s, n, _ in score), 159252480) == Fraction(5045, 216)
near = [tuple(map(int, l.split()[1:])) for l in raw if l.startswith("SET ")]
assert len(near) == 34 and Counter(a[0] for a in near) == {4: 28, 3: 6}
assert h("h6orders.txt") == "9817a2bc7f534933b2d826e5934f115c14c066c18c99744cba1133999422927c"
assert h("profile6.raw") == "0a2e31ba44bacfad3a17070943809a8317efda59c601e3a10f868e861942e5e1"
assert h("near17.txt") == "b2b6ae3a59f1ba8b4e36a95eb17902d74de18a4deddf0ab603807b2f1e74433f"
print("profile and score tables match; 1012 histograms, scores 4–35, mean 5045/216, 17 maxima modulo reversal")
