# Python 3, standard library only. Finite diagnostics, not an asymptotic proof.
from fractions import Fraction as F
from itertools import combinations
from random import Random

def echelon(rows, n):
    a = [list(map(F, x)) for x in rows]
    piv = []
    for j in range(n):
        i = len(piv)
        p = next((p for p in range(i, len(a)) if a[p][j]), None)
        if p is None:
            continue
        a[i], a[p] = a[p], a[i]
        a[i] = [x/a[i][j] for x in a[i]]
        for h, row in enumerate(a):
            if h != i and row[j]:
                a[h] = [x-row[j]*y for x, y in zip(row, a[i])]
        piv.append(j)
    return a, piv

def null(rows, n):
    a, piv = echelon(rows, n)
    for j in range(n):
        if j not in piv:
            v = [F(0)] * n
            v[j] = 1
            for i, p in enumerate(piv):
                v[p] = -a[i][j]
            yield v

def ds(x, y):
    a, b, c, d = (p-q for p, q in zip(x, y))
    return (a*a+2*b*b+c*c+2*d*d, 2*(a*b+c*d))

def check(P, k):
    n = len(P)
    dl = [[ds(x, y) for y in P] for x in P]
    L = sorted({v for row in dl for v in row} - {(0, 0)})
    idx = {v: j for j, v in enumerate(L)}
    r = len(L)-len(echelon(L, 2)[1])
    aug = [(1,)+p for p in P]
    q = n-len(echelon(aug, 5)[1])
    if not r:
        assert not q
    core, rows, snapshots = set(), [], []
    for h in range(1, min(k,n)+1):
        for I in combinations(range(n), h):
            for w in null(zip(*(aug[i] for i in I)), h):
                # Testing all kernel basis vectors suffices by linearity on I.
                supp = {i for i, c in zip(I,w) if c}
                core.update(supp)
                fs = []
                for y in range(n):
                    f = [F(0)]*len(L)
                    for i, c in zip(I,w):
                        if i != y:
                            f[idx[dl[y][i]]] += c
                    fs.append(f)
                for f, g in combinations(fs, 2):
                    R = [a-b for a,b in zip(f,g)]
                    assert sum(bool(a) for a in R) <= 2*k
                    assert all(not sum(a*v[i] for a,v in zip(R,L)) for i in range(2))
                    if any(R):
                        rows.append(R)
                snapshots.append((supp,fs))
    # Build a row basis retaining the original supports, not row-echelon ones.
    inds = []
    for R in rows:
        if len(inds) == r:
            break
        if len(echelon(inds+[R],len(L))[1]) > len(inds):
            inds.append(R)
    B0 = {j for R in inds for j,a in enumerate(R) if a}
    assert len(B0) <= 2*k*r
    assert all(not a or j in B0 for R in rows for j,a in enumerate(R))
    X = {j for supp,fs in snapshots for j,a in enumerate(fs[0]) if a and j not in B0}
    if len(X) >= 2:
        assert n <= 2*k*k
    else:
        B = B0|X
        for supp,fs in snapshots:
            for x in supp:
                for y in range(n):
                    if y != x and idx[dl[x][y]] not in B:
                        assert any(j != x and dl[j][y] == dl[x][y] for j in supp)
        t = len(B)
        assert all(sum(y != x and idx[dl[x][y]] not in B for y in core) <= (k-1)*(2*t+k) for x in core)
    return len(core), len(rows), len(X), int(r == 0)

rng = Random(3007)
cases = [((),4), (((0,0,0,0),),3), (((0,0,0,0),(1,0,0,0)),5)]
for i in range(72):
    n = 3+i%5
    A = [(a,b,c,d) for a in range(3) for b in range(1+(i%3==1))
         for c in range(1+2*(i%3!=0)) for d in range(1+(i%3==1))]
    if len(A) < n:
        A = [(a,0,0,0) for a in range(n+2)]
    cases.append((tuple(rng.sample(A,n)), 3+i%3))
tot = [0,0,0,0]
for P,k in cases:
    out = check(P,k)
    tot = [a+b for a,b in zip(tot,out)]
print("cases, core memberships, nonzero paired rows, exceptional-label counts, r=0 cases:")
print(len(cases), *tot)
