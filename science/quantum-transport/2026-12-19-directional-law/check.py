"""Exact small checks of the two projections and the one-sided overlap bound."""
from fractions import Fraction as Q
from itertools import permutations, product

count = 0
for ns in ((1,1,1,1), (1,2,1,1)):
    labels = [j for j,n in enumerate(ns) for _ in range(n)]
    n = len(labels)
    for w in permutations(range(n)):
        T = [[0]*4 for _ in range(4)]
        for i,j in enumerate(w):
            T[labels[i]][labels[j]] += 1
        for f in product(range(3), repeat=4):
            count += 1
            flux = [ns[i]*f[i]-sum(a*b for a,b in zip(row,f))
                    for i,row in enumerate(T)]
            pair = [[Q(0)]*4 for _ in range(4)]
            for u in (0,1):
                e = [int(v>u) for v in f]
                r = [ns[i]*e[i]-sum(a*b for a,b in zip(row,e))
                     for i,row in enumerate(T)]
                tot = sum(max(a,0) for a in r)
                if not tot:
                    continue
                for i,j in product(range(4),repeat=2):
                    v = Q(max(r[i],0)*max(-r[j],0),tot)
                    pair[i][j] += v
                    pair[j][i] -= v
            assert list(map(sum,pair)) == flux
            for i in range(4):
                for j in range(4):
                    assert pair[i][j]*(f[i]-f[j]) >= 0
                    assert abs(pair[i][j]) <= min(ns[i],ns[j])*abs(f[i]-f[j])
                for m in (-1,1):
                    assert sum(max(0,m*a) for a in pair[i]) <= ns[i]*max(m*(f[i]-a) for a in f)
            for s in product((0,1),repeat=4):
                left = sum(a*b for a,b in zip(flux,s))
                u = [sum(T[j][i] for j in range(4) if s[j]!=s[i]) for i in range(4)]
                c = sum(x*y for x,y in zip(u,s))
                right = sum(u[i]*u[j]*(f[i]-f[j]) for i,j in product(range(4),repeat=2)
                            if s[i] and not s[j])
                assert left*c == right and (c or left==0)
print("Checked",count,"assignments with 16 price cuts each.")
