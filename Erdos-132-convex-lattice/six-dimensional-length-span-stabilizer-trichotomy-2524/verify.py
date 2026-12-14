"""Exact auxiliary checks for the stabilizer trichotomy (standard library)."""
from fractions import Fraction as F
from itertools import product


def rank(rows):
    rows = [list(map(F,r)) for r in rows]
    i = 0
    for j in range(len(rows[0])):
        p = next((h for h in range(i,len(rows)) if rows[h][j]), None)
        if p is None:
            continue
        rows[p],rows[i] = rows[i],rows[p]
        d = rows[i][j]
        rows[i] = [x/d for x in rows[i]]
        for h in range(i+1,len(rows)):
            a = rows[h][j]
            rows[h] = [x-a*y for x,y in zip(rows[h],rows[i])]
        i += 1
    return i


cases = []
for v in range(8,13):
    for k in range(2,7):
        if 6%k or k < v-6:
            continue
        for vt in range(v,13):
            if vt%k or (k < 6 and vt >= 10):
                continue
            cases.append((v,k,vt))
assert cases == [(8,2,8),(8,3,9),(8,6,12),(9,3,9),(9,6,12),
                 (10,6,12),(11,6,12),(12,6,12)]
print("Possible (v, stabilizer degree, extended dimension):", cases)

# K=Q(a), a^3=2.  G(t)=[[1,0,t],[0,t,1],[t,1,3]].
# Encode 1,a,a^2,t,at,a^2t as six coordinates for the pairings.
G = [[(1,0),(0,0),(0,1)],
     [(0,0),(0,1),(1,0)],
     [(0,1),(1,0),(3,0)]]


def pairing(p,q):
    i,r = p
    j,s = q
    m,k = divmod(r+s,3)
    z = [0]*6
    z[k],z[k+3] = (2**m*x for x in G[i][j])
    return z


for v in (8,9):
    vs = list(product(range(3),repeat=2))[:v]
    pairings = [pairing(p,q) for p in vs for q in vs]
    distances = [pairing(p,p) for p in vs]
    for p in vs:
        for q in vs:
            distances.append([a+b-2*c for a,b,c in
                              zip(pairing(p,p),pairing(q,q),pairing(p,q))])
    assert rank(pairings)==rank(distances)==6
    print("Example v, pairing rank, squared-length rank:",v,6,6)


def f(t):
    return t**3-3*t+1


def det(t):
    g = [[a+b*t for a,b in row] for row in G]
    a,b,c = g[0]
    d,e,h = g[1]
    i,j,k = g[2]
    return a*(e*k-h*j) - b*(d*k-h*i) + c*(d*j-e*i)


for n in range(-20,21):
    assert det(F(n,7))==-f(F(n,7))
intervals = [(-2,-1),(0,1),(1,2)]
assert all(f(a)*f(b)<0 for a,b in intervals)
assert all(f(i) for i in (-1,1))
print("Distinct root intervals:", intervals)
print("Inertia on the three roots (positive,negative,zero):",
      [(1,1,1) if b<0 else (2,0,1) for a,b in intervals])
