"""Independent arithmetic replay. Run with Python 3.10+ and assertions on."""
from ast import literal_eval
from functools import lru_cache
from math import gcd, prod
from pathlib import Path
import re

if not __debug__:
    raise SystemExit("Run with assertions enabled.")
source, = Path(__file__).resolve().parent.glob('OeisA245211*.lean')
text = source.read_text(encoding='utf-8')
P = literal_eval(re.search(r'abbrev bases .* := (\[.*\])', text)[1])
A = prod(P)
assert A == 2**175+1 and len(P) == 11 and len(set(P)) == 11
known = set()
for p, a, row in re.findall(r'⟨(\d+), (\d+), (\[[0-9, ]*\])⟩', text):
    p, a, row = int(p), int(a), literal_eval(row)
    assert p > 1 and p not in known and prod(row) == p-1 and set(row) <= known
    assert pow(a, p-1, p) == 1
    assert all(pow(a, (p-1)//q, p) != 1 for q in set(row))
    known.add(p)
assert set(P) <= known
probes = [3, 5, 11, 13, 19, 29, 37, 53, 59]
for q in probes:
    assert {pow(2, i, q) for i in range(q-1)} == set(range(1, q))
m = prod(probes[:5])
M = prod(probes)
assert m == 40755 and M == 136744069605 < 2**174
print(len(known), 'order certificates', len(P), 'factors', m, M)

# The table indexed by 429 residues and the prices from the source.
packed = int(re.search(r'def V .* := \((0x[0-9a-f]+)', text)[1], 16)
v = [(packed >> (9*i)) % 512 for i in range(429)]
line = text.split('def price (p')[1].split('\n\n')[0]
prices = {int(p): int(c) for p, c in re.findall(r'if p = (\d+) then (\d+)', line)}
assert set(prices) == set(P) and sum(prices.values()) == 1965
for i in range(429):
    if i != 428 and gcd(i, 429) == 1:
        assert 22 + v[i] <= v[(2*i+1) % 429]
    for p in P:
        j = i*p % 429
        assert v[j] + 374*(j == 428) <= v[i]+prices[p]
assert 22*175 > 1965+2*880
print('prices', [prices[p] for p in P], 'total', sum(prices.values()))

# All subsets are represented by ordinary binary masks.
full = (1 << len(P))-1
digits = [[i for i in range(len(P)) if a >> i & 1] for a in range(full+1)]
weight = [3 if p == 1051 else 2 if p == 34010032331525251 else 1 for p in P]
value = [prod(P[i] for i in row) for row in digits]
small = [sum(weight[i] for i in row) for row in digits]
size = [len(row) for row in digits]
assert small[full] == 14

@lru_cache(None)
def branches(used, tiny):
    limit, costs = (4, small) if tiny else (5, size)
    left = full ^ used
    take = left
    out = []
    while take:
        nxt = used | take
        if costs[nxt] <= limit:
            out.append((nxt, value[take]))
        take = (take-1) & left
    return out

def no_return():
    counts = [0]*5
    def walk(used, x):
        counts[small[used]] += 1
        for nxt, d in branches(used, True):
            y = (d*x-1)*pow(2, -1, m) % m
            while gcd(y, m) == 1:
                assert y != m-1
                if small[nxt] < 4:
                    walk(nxt, y)
                y = (y-1)*pow(2, -1, m) % m
    walk(0, m-1)
    print('short-return searches by cost', counts)

def paths(back):
    keys = set()
    counts = [0]*6
    def walk(used, x):
        counts[size[used]] += 1
        u = value[used] % M
        key = (2*x+u) % M if back else value[full ^ used]*x % M
        keys.add(key)
        if size[used] == 5:
            return
        for nxt, d in branches(used, False):
            w = value[nxt] % M if back else 1
            y = key if back else (d*x-1)*pow(2, -1, M) % M
            for _ in range(60):
                if gcd(y, M) != gcd(w, M):
                    break
                walk(nxt, y)
                if (y+w) % M == 0:
                    break
                y = (2*y+w) % M if back else (y-1)*pow(2, -1, M) % M
            else:
                raise AssertionError('unit run did not end')
    walk(0, M-1)
    print('right' if back else 'left', counts, 'visits', sum(counts), 'distinct', len(keys))
    return keys

no_return()
L, R = paths(False), paths(True)
assert L.isdisjoint(R)
print('direct intersection is empty')
# Check the separate, compact separator as well.
masks = [int(t, 16) for t in re.findall(r'def mask[ABC] .* := (0x[0-9a-f]+)', text)]
assert len(masks) == 3
tables = [bytes((v >> i) & 1 for i in range(q))
          for v, q in zip(masks, (94109, 94111, 94117))]
for row, bit in [(L, 1), (R, 0)]:
    assert all(sum(t[x % len(t)] for t in tables) % 2 == bit for x in row)
print('parity separator verified on every visited key')
