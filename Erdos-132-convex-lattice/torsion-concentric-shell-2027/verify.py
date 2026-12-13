"""Exact diagnostic checks; the analytic proof does not rely on enumeration."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product
from math import gcd

def bounds():
    # Bounds for the trigonometric comparisons, using pi < 22/7.
    assert F(44, 63) < F(7, 10)
    assert (5 - 2 * F(59, 50)**2)**2 < 5  # 2 sin(pi/5) < 1.18
    assert F(7, 4)**2 > 3  # 2 sin(pi/12) > 1/2
    assert 2 - F(44, 91)**2 > F(17, 10)
    assert F(44, 119) < F(19, 50) and (3 - 2 * F(19, 50))**2 > 5
    for s in (F(50, 109), F(17, 10)):
        assert (s - 1/s)**2 < 3
    assert F(9,4)*F(5,4)*F(1,4) == F(45,64) < 1
    # z^2-3z+1=0: Norm(z(z+4)) using the multiplication matrix.
    # z(z+4)=7z-1; its product with z is 20z-7.
    assert (-1)*20 - 7*(-7) == 29
    assert (F(17,10)**2 - 2)**2 < 3
    checked = 0
    for h in range(13,10001):
        k = (h-1)//2 if h%2 else h//2 - (1 if h%4 == 0 else 2)
        assert gcd(k,h) == 1 and abs(2*k-h) <= 4
        checked += 1
    return checked

def gaps():
    angles = {F(k,h) for h in range(1,17) for k in range(h)}
    order9 = [x for x in angles if x.denominator == 9]
    compatible = [(x,y) for x in order9 for y in angles
                  if (y-x).denominator <= 16]
    assert all(9 % y.denominator == 0 for x,y in compatible)
    assert len(compatible) == 6*9
    # Nine gaps >= 1/10 leave any one gap <= 1/5.
    choices = sorted(x for x in angles
                     if F(1,10) <= x <= F(1,5) and x.denominator != 9)
    checked = 0
    def visit(word,total):
        nonlocal checked
        if len(word) == 9:
            if total == 1:
                checked += 1
                assert any(word[i-1] == word[i] == F(1,10) for i in range(9))
            return
        for x in choices:
            if total + x + F(8-len(word),10) > 1:
                break
            visit(word+[x],total+x)
    visit([], F(0))
    assert checked > 0
    return len(compatible), checked

def cosets():
    # Model the torsion subgroup by Z/h and the two nontorsion residues by
    # levels +/-1 in Z. A mixed length is indexed by the residue at level +1.
    cases = saturated = balanced = 0
    for h in range(3,8):
        for a in range(3,h+1):
            for U in combinations(range(h), a):
                G = {j for j in range(h) if all((u+j)%h in U for u in U)}
                assert a % len(G) == 0
                pins = list(product((-1,1),range(h)))
                rows = [tuple(s*(v-u)%h for u in U) for s,v in pins]
                masks = [sum(1<<x for x in r) for r in rows]
                for b in (a-1,a):
                    for V in combinations(range(2*h),b):
                        cases += 1
                        if not all(masks[i]==masks[V[0]] for i in V):
                            continue
                        saturated += 1
                        counts = Counter(x for i in V for x in rows[i])
                        assert len(counts) == a and set(counts.values()) == {b}
                        assert b <= 2*len(G)
                        for i,j in combinations(V,2):
                            if pins[i][0]==pins[j][0]:
                                assert (pins[i][1]-pins[j][1])%h in G
                        if b==a and len(G)<a:
                            balanced += 1
                            assert a == 2*len(G)
                            assert all(sum(pins[i][0]==s for i in V)==len(G)
                                       for s in (-1,1))
    assert balanced
    return cases,saturated,balanced

def trim(p):
    while len(p)>1 and p[-1]==0:
        p.pop()
    return p

@lru_cache(None)
def cyclo(m):
    # Divide X^m-1 by all cyclotomic polynomials of proper divisor order.
    p = [-1]+[0]*(m-1)+[1]
    for d in range(1,m):
        if m%d:
            continue
        q = cyclo(d)
        r = [0]*(len(p)-len(q)+1)
        for j in reversed(range(len(r))):
            r[j] = p[j+len(q)-1]
            for i,a in enumerate(q):
                p[i+j] -= a*r[j]
        assert not any(p)
        p = trim(r)
    assert p[-1] == 1
    return tuple(p)

def partition(labels):
    ids = {}
    return tuple(ids.setdefault(x,len(ids)) for x in labels)

def conjugates(m):
    # Work in Z[X]/Phi_m, X primitive. No approximate cosines.
    f = cyclo(m)
    d = len(f)-1
    one = (1,)+(0,)*(d-1)
    zero = (0,)*d
    powers = [one]
    for _ in range(m):
        a = powers[-1]
        powers.append(tuple((a[i-1] if i else 0)-a[-1]*f[i] for i in range(d)))
    assert powers[-1] == one
    assert len(set(powers)) == m
    def combine(terms):
        r = [0]*d
        for k,a in terms:
            if a:
                for i,u in enumerate(powers[k%m]):
                    r[i] += a*u
        return tuple(r)
    def scale(a,v):
        return tuple(a*x for x in v)
    def add(*args):
        return tuple(map(sum,zip(*args)))
    def mul(u,v):
        return combine((i+j,a*b) for i,a in enumerate(u) if a
                       for j,b in enumerate(v) if b)
    def C(x):
        return add(powers[x%m],powers[-x%m])
    def labels(A,B,t,center):
        t2 = mul(t,t)
        out = []
        for W,sq in ((A,one),(B,t2)):
            out.extend(add(scale(2,sq),scale(-1,mul(sq,C(u-v))))
                       for u,v in combinations(W,2))
            if center:
                out += [sq]*len(W)
        out.extend(add(one,t2,scale(-1,mul(t,C(u-v)))) for u in A for v in B)
        assert zero not in out
        return out
    units = [k for k in range(m) if gcd(k,m)==1]
    assert len(units)==d
    @lru_cache(None)
    def automorphism(k,p):
        return combine((k*i,a) for i,a in enumerate(p) if a)
    q = m//10
    phi = C(q)
    inv = add(phi,scale(-1,one))
    assert mul(phi,inv) == one
    assert add(scale(2,one),scale(-1,C(2*q))) == add(scale(3,one),scale(-1,phi))
    # For t=phi, the fifth-turn chord is never mixed at any sampled order.
    assert all(C(k) != add(scale(3,one),scale(-1,phi)) for k in range(m))
    # Fixed masks include a nearly regular grid and a less symmetric pair.
    masks = [(list(range(0,9*q,q)),list(range(0,7*q,q))),
             ([x for x in range(m) if (7*x+1)%11<8][:17],
              [x for x in range(m) if (3*x+2)%7<4][:11])]
    tests = shifted = pairs = 0
    for (A,B),center,kind in product(masks,(False,True),range(3)):
        t = [phi,inv,C(1)][kind]
        labels0 = labels(A,B,t,center)
        profile = partition(labels0)
        for k in units:
            flipped = k%10 in (3,7) if kind<2 else 4*min(k,m-k)>m
            rad = ([inv,phi,scale(-1,C(k))] if flipped else [phi,inv,C(k)])[kind]
            assert automorphism(k,t) == scale(-1 if flipped else 1,rad)
            Ak = [k*u%m for u in A]
            Bk = [(k*v+(m//2 if flipped else 0))%m for v in B]
            new = labels(Ak,Bk,rad,center)
            assert all(y==automorphism(k,x) for x,y in zip(labels0,new))
            assert partition(new)==profile
            tests += 1
            shifted += int(flipped)
            pairs += len(new)
    return tests,shifted,pairs

if __name__ == '__main__':
    print('bounds; near-antipodal units:',bounds())
    print('order-nine compatibility pairs; admissible gap words:',*gaps())
    print('two-coset masks; saturated; balanced nonregular:',*cosets())
    rows = [conjugates(m) for m in (10,20,30,40,60,70,90)]
    print('conjugated profiles; pi shifts; squared-pair labels:',*map(sum,zip(*rows)))
    print('PASS (finite diagnostics, not the analytic proof)')
