"""Independent switching-parity roster for order 22 normal P8, at least two pins."""
from collections import Counter
from fractions import Fraction as Q
from hashlib import sha256
from itertools import combinations
from math import factorial

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")

D = Q("1.143")
def cos_lower(x):
    return sum((-1)**i*x**(2*i)/factorial(2*i) for i in range(4))

assert cos_lower(Q(".3555")) > (D+1)/(2*D)
assert cos_lower(Q(".5055")) > 1/D
assert 6*Q(".3555")+2*Q(".5055") > Q(22, 7)
assert Q(".162")**2+Q("1.732")*Q(".162") > D*D-1
assert Q("1.732")**2 < 3 and D+3*Q(".162") < Q("1.732")
assert Q(1, 169)+Q("1.732")/13 > Q("1.0673")**2-1
assert Q(".032") < 1/(26*D)
assert Q(".49")-Q(".49")**3/6 > 1/(2*Q("1.0673"))
assert Q("1.572")**13*2**23 < factorial(13)
assert Q("3.7321")-2 > 0 and (Q("3.7321")-2)**2 > 3
assert Q("1.932")**2 > Q("3.7321")
G = [3*i+i*(i-1)//2 for i in range(6)]
assert G == [0, 3, 7, 12, 18, 25]
assert all(G[i+1]-G[i] > 1 for i in range(5))
print("angle, scale, successor and pin caps checked")

def reversebits(v, k):
    return sum(((v >> i) & 1) << (k-1-i) for i in range(k))

def dimension(groups, S, M, raw):
    # Put the two signs of each component on separate sheets.
    parent = list(range(2*(raw+1)))
    def find(x):
        while parent[x] != x:
            x = parent[x]
        return x
    def link(a, b, parity):
        for sign in (0, 1):
            parent[find(2*a+sign)] = find(2*b+(sign ^ parity))
    for j in range(5):
        if (M >> j) & 1:
            link(groups[j][-1], groups[j+1][0], 1)
    for j in S:
        if len(groups[j]) == 1:
            link(groups[j][0], raw, 0)
    signed = [(find(2*j), find(2*j+1)) for j in range(raw+1)]
    def fixed(x):
        return x[0] == x[1]
    for j in range(5):
        if (M >> j) & 1:
            continue
        a, b = signed[groups[j][-1]], signed[groups[j+1][0]]
        if a == b[::-1] or (fixed(a) and fixed(b)):
            return 0
    root = [min(z) for z in signed]
    free = {root[j] for j in range(raw+1) if not fixed(signed[j])}
    residual = [[root[i] for i in groups[j]] for j in S if len(groups[j]) > 1]
    while True:
        for i, row in enumerate(residual):
            candidates = [z for z in row if z != root[raw] and z in free
                          and sum(r.count(z) for r in residual) == 1]
            if candidates:
                free.remove(candidates[0])
                residual.pop(i)
                break
        else:
            return 1+len(free)

names, dims, bounds, excluded, charts, sources = [], Counter(), Counter(), Counter(), Counter(), Counter()
for u in range(4):
    raw = 6+u
    for gaps in combinations(range(1, raw), 5):
        p = (0, *gaps, raw)
        groups = [tuple(range(a, b)) for a, b in zip(p, p[1:])]
        shape = tuple(map(len, groups))
        for mask in range(1, 256):
            S = tuple(j for j in range(6) if mask & (1 << j))
            if not S or any(set(range(j, j+4)) <= set(S) for j in range(3)):
                continue
            O, J = mask >> 6, mask.bit_count()
            if J < 4+u:
                continue
            for M in range(128):
                e = M.bit_count()
                pins = [i for i in range(2, 15-u)
                        if J <= 14-u-i and e+(14-u-i)+J >= 23]
                if not pins:
                    continue
                assert pins == list(range(2, min(5, e+J-9-u, 14-u-J)+1))
                assert u+max(pins) <= len(S)
                rev = reversebits(M & 31, 5)+32*reversebits(M >> 5, 2)
                ss = ''.join(str(j+1) for j in S)
                rs = ''.join(str(6-j) for j in reversed(S))
                nm = ''.join(map(str, shape))+f':{ss}:{O}:{M}:'
                rn = ''.join(map(str, reversed(shape)))+f':{rs}:{O}:{rev}:'
                if nm > rn:
                    continue
                sources[u] += 1
                dim = dimension(groups, S, M, raw)
                if not dim:
                    excluded[u] += 1
                    continue
                names.append(nm)
                bounds[max(pins)] += 1
                charts[u] += 1
                dims[dim] += 1

assert len(names) == len(set(names))
print("canonical pre-parity rows by omitted count", sorted(sources.items()))
print("forced absent switches by omitted count", sorted(excluded.items()))
print("surviving rows", len(names), "by omitted count", sorted(charts.items()))
print("dimensions", sorted(dims.items()))
print("upper pin caps", sorted(bounds.items()))
print("sorted names SHA-256", sha256(("\n".join(sorted(names))+"\n").encode()).hexdigest())
