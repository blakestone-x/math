"""Exact finite diagnostics only. Run python3 -IB verify.py."""
from collections import Counter
from itertools import product
from math import comb, gcd


def cpow(x, y, a, b):
    u, v = 1, 0
    for t in [y] * a + [-y] * b:
        u, v = x*u - t*v, x*v + t*u
    return u, v


# Tensor finite differences annihilate every total degree below l.
pairings = examples = 0
for l in range(2, 13):
    for f in range(l+1):
        g = l-f
        p = [(2*i-j+3, i+2*j-1, (-1)**(i+j)*comb(f,i)*comb(g,j))
             for i in range(f+1) for j in range(g+1)]
        def moment(a, b):
            z = [cpow(x,y,a,b) for x,y,_ in p]
            return tuple(sum(q[e]*u for q, (_,_,u) in zip(z,p)) for e in (0,1))
        assert all(moment(a,b) == (0,0) for a in range(l) for b in range(l-a))
        mm = [sum(u*u for u in moment(a,l-a)) for a in range(l+1)]
        assert mm[0] > 0
        # No explicit 0**0 ambiguity: the zeroth polynomial power is one.
        for k in range(l//2+1, l+1):
            w = [(x,y,u*(x*x+y*y)**(l-k)) for x,y,u in p]
            assert sum(u for _,_,u in w) == 0
            for j in range(1,k+1):
                got = sum(u*v*((x-a)**2+(y-b)**2)**j
                          for x,y,u in w for a,b,v in p)
                want = (0 if j < k else (-1)**l * sum(
                    comb(k,a)*comb(k,l-a)*mm[a] for a in range(l-k,k+1)))
                assert got == want
                pairings += 1
        examples += 1
print("weighted moment examples / exact pairings", examples, pairings)

# Count eligible bidegrees directly, not by their proposed pivot-index bound.
patterns = bonus = 0
for mask in range(1 << 15):
    piv = [j+2 for j in range(15) if mask >> j & 1]
    total = b = 0
    for j,l in enumerate(piv,1):
        ok = sum(all(k in piv for k in range(l//2+1,l+1) if max(a,l-a)<=k)
                 for a in range(l+1))
        assert ok <= 2*j+1
        if ok > 2*j:
            assert l == 2*j and piv[0] == j+1
            b += 1
        total += ok
    assert b <= 1 and total <= len(piv)*(len(piv)+1)+1
    patterns += 1
    bonus += b
print("radial pivot subsets / admitting a bonus", patterns, bonus)

# Cubic boundary vectors: formal squared length of (x, sqrt(t)*y) is x²+t y²,
# t³=4t−1 and t^{-1}=4−t².
def polyadd(a,b):
    return tuple(x+y for x,y in zip(a,b))


def polytimes(a,b):
    h = [0]*5
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            h[i+j] += x*y
    for i in (4,3):
        h[i-2] += 4*h[i]
        h[i-3] -= h[i]
    return tuple(h[:3])


one, zero, t, inv = (1,0,0), (0,0,0), (0,1,0), (4,0,-1)
assert polytimes(t,inv) == one and all(x**3 - 4*x + 1 for x in (-1,1))
z = [(one,zero), (zero,one), (t,inv)]
gram = [[polyadd(polytimes(x,X), polytimes(t,polytimes(y,Y)))
         for X,Y in z] for x,y in z]
assert gram == [[one, zero, t], [zero,t,one], [t,one,(4,0,0)]]
print("cubic boundary: exact Gram matrix in span{1,t}")

# Rational rank by integer elimination, for a degree-two example.
def rank(a):
    a = [list(row) for row in a]
    i = 0
    for j in range(len(a[0])):
        t = next((l for l in range(i,len(a)) if a[l][j]), None)
        if t is None:
            continue
        a[t], a[i] = a[i], a[t]
        for l in range(i+1,len(a)):
            a[l] = [a[i][j]*x-a[l][j]*y for x,y in zip(a[l],a[i])]
        i += 1
    return i


def dist(p,q):
    a,b,c,d = [x-y for x,y in zip(p,q)]
    return a*a+2*b*b+c*c+2*d*d, 2*(a*b+c*d)


checks = 0
for v in (3,4):
    z = [q for q in product(range(2),repeat=4) if v == 4 or q[-1] == 0]
    assert rank(z) == v and z[0] == (0,0,0,0)
    labels = set(dist(p,q) for p in z for q in z if p != q)
    assert rank(list(labels)) == 2
    for a,b in product(range(-3,4),repeat=2):
        if not (a or b):
            continue
        G = [[a*x+b*y for x,y in [dist(p,q) for q in z]] for p in z]
        # Basis e_i − e_0 on H; dot-product Gram itself is invertible.
        C = [[G[i][j]-G[i][0]-G[0][j] for i in range(1,len(z))]
             for j in range(1,len(z))]
        assert 2*v-4 <= rank(C) <= sum(any(t) for t in G)
        checks += 1
print("weighted adjacency compressions", checks)

small = 0
for m in range(3,15):
    for mask in range(1,1<<m):
        A = [i for i in range(m) if mask >> i & 1]
        T = {(x-y) % m for x in A for y in A}
        if 2*len(T) >= 3*len(A):
            continue
        assert all((x-y) % m in T for x in T for y in T)
        small += 1
print("small cyclic differences checked", small)

primes = composites = 0
for k in range(5,301):
    phi = sum(gcd(x,k)==1 for x in range(1,k+1))
    if phi < k-1:
        assert (2*(k//2)-phi+1)**2 >= k
        composites += 1
        continue
    for omit,center in ((0,0),(1,0),(0,1)):
        n = k-omit+center
        data = Counter(min(j-i,k-j+i) for j in range(k-omit) for i in range(j))
        assert set(data.values()) == {k-2*omit}
        if center:
            assert k % 6
            data["radius"] = k
        assert len(data) == n//2 and max(data.values()) <= n
        assert len(data) - phi//2 == center
    primes += 1
print("prime orders (three families each) / composite checks", primes, composites)
