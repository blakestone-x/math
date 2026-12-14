"""Exact finite diagnostics, not the proof. Python 3, no dependencies."""
from collections import Counter
from functools import cmp_to_key
from itertools import product
from math import isqrt

def dot(u,v):
    return u[0]*v[0] + u[1]*v[1]

def det(u,v):
    return u[0]*v[1] - u[1]*v[0]

def norm(u):
    return dot(u,u)

def diff(u,v):
    return u[0]-v[0], u[1]-v[1]

def cmp(u,v):
    h = lambda p: int(p[1]<0 or (p[1]==0 and p[0]<0))
    return h(u)-h(v) if h(u)!=h(v) else -det(u,v)

def shell(r):
    pts = set()
    for x in range(-r,r+1):
        y = isqrt(r*r-x*x)
        if x*x+y*y==r*r:
            pts.update([(x,y),(x,-y)])
    return sorted(pts,key=cmp_to_key(cmp))

diag = Counter()
def check(A,center2,radii):
    # Points are integral.  The pin center is the origin.
    a = len(A)
    assert a>=4 and center2!=(0,0)
    v = [diff((2*p[0],2*p[1]),center2) for p in A]
    assert len(set(map(norm,v)))==1 and sorted(v,key=cmp_to_key(cmp))==v
    X = {r:shell(r) for r in radii}
    pins = sum(X.values(),[])
    b = len(pins)
    s = len(X)
    ds = {norm(diff(p,x)) for p in A for x in pins}
    D = len(ds-{0})
    rank = {d:i for i,d in enumerate(sorted(ds|{0}))}
    diag['shared'] += int(0 in ds)
    edges = list(zip(A,A[1:]+[A[0]]))
    keep = [pair for pair in edges if det(*pair)]
    diag['drops_'+str(a-len(keep))]+=1
    e = a-2
    assert e<=len(keep) and e<=2*D
    keep = keep[:e]
    for x in pins:
        gap = lambda p,q: abs(rank[norm(diff(p,x))]-rank[norm(diff(q,x))])
        assert sum(gap(*f) for f in edges)<=2*D
        assert sum(gap(*f) for f in keep)<=2*D
        diag['central_pins'] += int((2*x[0],2*x[1])==center2)
    assert all(sum(norm(p)==norm(q) for q in A)<=2 for p in A)
    counts = Counter()
    F = {}
    for i,(p,q) in enumerate(keep):
        for r,xs in X.items():
            f = {(rank[norm(diff(p,x))],rank[norm(diff(q,x))]) for x in xs}
            assert len(f)==len(xs)
            F[i,r] = f
            counts.update(f)
    w = lambda f: max(0,6*D-e*abs(f[0]-f[1]))
    weight = sum(w(f)*n for f,n in counts.items())
    W2 = sum(w(f)**2 for f in counts)
    E = sum(n*n for n in counts.values())
    assert weight>=4*D*e*b
    assert W2*e<=12*D*D*(6*D)**2 and weight**2<=W2*E
    assert 27*D*D*E>=e**3*b*b
    local = Counter()
    for (i,r),(j,t) in product(F, repeat=2):
        p,q = keep[i]
        u,v = keep[j]
        hits = len(F[i,r]&F[j,t])
        # On the entire source circle: equal constant terms, and
        # equal row Gram matrices after scaling each row by pin radius.
        full = (norm(p)+r*r==norm(u)+t*t and norm(q)+r*r==norm(v)+t*t
                and r*r*norm(p)==t*t*norm(u) and r*r*norm(q)==t*t*norm(v)
                and r*r*dot(p,q)==t*t*dot(u,v))
        if not full:
            assert hits<=4
            local['ordinary'] += hits
            diag['max_ordinary'] = max(diag['max_ordinary'],hits)
        else:
            assert hits<=len(X[r])
            if det(p,q)*det(u,v)<0:
                diag['reflected_hits']+=hits
            if r==t:
                assert norm(p)==norm(u)
                local['equal'] += hits
            else:
                assert norm(p)==norm(q)==t*t and norm(u)==norm(v)==r*r
                local['swapped'] += hits
        diag['charts']+=1
    assert sum(local.values())==E
    assert local['ordinary']<=4*e*e*s*s
    assert local['equal']<=2*e*b
    assert local['swapped']<=4*(s-1)*b
    if s==1 and b>=a:
        assert e*e*b<=162*D*D
        diag['cross_bound']+=1
    diag.update(local)
    diag['cases']+=1

for r,(x,y),stride,R in product((5,13,25),
        ((1,0),(3,4),(5,0),(5,5),(10,10),(13,0),(20,-5),(-5,12)),
        (1,2,3), ((5,),(25,),(3,4,5),(5,10,13,25))):
    check([(a+x,b+y) for a,b in shell(r)[::stride]],(2*x,2*y),R)
# Opposite vertical edges are a scaled reflection, and both other
# edge lines go through the pin center.  This tests genuine swaps.
check([(6,8),(3,4),(3,-4),(6,-8)],(25,0),(5,10))
assert all(diag[q]>0 for q in ('swapped','reflected_hits','central_pins',
                               'shared','drops_0','drops_1','drops_2'))
print('cases charts single-shell comparisons:',diag['cases'],diag['charts'],diag['cross_bound'])
print('shared-site cases, central pins, 0/1/2 radial edges:',
      diag['shared'],diag['central_pins'],*(diag['drops_'+str(k)] for k in range(3)))
print('ordinary/equal/swapped, reflected exceptions, max ordinary per chart:',
      *(diag[k] for k in ('ordinary','equal','swapped','reflected_hits','max_ordinary')))
# Compare all numerical constants exactly using powers and signed rationals.
from fractions import Fraction as Q
assert 162<6**3
assert 4*3000>9*11**3 and 16**4<3**4*10**3
assert 100**9>30000**4
assert Q(3,7)*(Q(1,3000)-Q(1,10000))==Q(1,10000)
assert Q(100**3,10000)>8 and 2*5000==10000
for n in range(100,110):
    assert 11*(n//10)>=n
for i in range(1,1000):
    x=Q(i,1000)
    assert (1-x)**(-2)>=1+2*x
print('threshold constants and telescoping diagnostics: pass')
