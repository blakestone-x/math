"""Verify the 49 cosets using permutations on four and three letters."""
from itertools import permutations, combinations
from math import gcd
from collections import Counter
from ast import literal_eval
from pathlib import Path

if not __debug__:
    raise RuntimeError('Run the checker with Python assertions enabled.')


def parity(p):
    return sum(a > b for a,b in combinations(p,2)) % 2

def inverse(p):
    return tuple(p.index(x) for x in range(len(p)))

def comp(p, q):
    return tuple(p[i] for i in q)

def mul(x, y):
    p,r,b = x
    q,s,c = y
    return comp(p,q), comp(r,s), b ^ c

G = [(p,r,b) for p in permutations(range(4)) for r in permutations(range(3))
     if parity(p) == parity(r) for b in range(4)]
cosets = literal_eval((Path(__file__).parent/'win').read_text())
assert len(G) == 288
assert len(cosets) == 49
seen = set()
indices = []
for line in cosets:
    assert set(line).issubset(range(len(G)))
    assert seen.isdisjoint(line)
    seen.update(line)
    p,r,b = G[line[0]]
    a_inv = inverse(p), inverse(r), b
    H = {mul(a_inv, G[i]) for i in line}
    assert len(H) == len(line)
    assert all(mul(x,y) in H for x in H for y in H)
    assert len(G) % len(H) == 0
    indices.append(len(G)//len(H))
assert Counter(indices) == Counter({48:47, 96:1, 144:1})
assert all(gcd(i,j)==48 for i,j in combinations(indices,2))
print('Checked',len(indices),'cosets in group of order',len(G))
print('Indices',Counter(indices))
print('Pairwise gcd',Counter(gcd(i,j) for i,j in combinations(indices,2)))
print('Unused labels',sorted(set(range(len(G)))-seen))
