"""Independent signed-slot and cyclic-gap diagnostics for the 2028 proof.
Exact integer angles. No use of these finite fixtures to infer continuity.
"""
from itertools import combinations,chain

def sep(u,v,h):
    return min((u-v)%h,(v-u)%h)

def subsets(A):
    return chain.from_iterable(combinations(A,k) for k in range(1+len(A)))

def endpoints(h,s):
    return sorted({(sign*(h//2-s))%h for sign in (-1,1)})

def missing(h,d,d0,mixed):
    candidates = endpoints(h,d0)
    allowed = [c for c in candidates if all(sep(c,v,h)>d for v in mixed)]
    assert len(allowed)+len(mixed)<=2
    if d0==0 and mixed:
        assert not allowed
    return len(allowed)

def local():
    outer = inner = exact = opposite = small = 0
    for h in range(6,198,2):
        for delta in range(1,h//6+1):
            for xi in range(delta):
                for mixed in subsets(endpoints(h,xi)):
                    if 2*xi<delta:
                        if all(sep(u,v,h)>=delta for u,v in combinations(mixed,2)):
                            assert len(mixed)<=1
                            small+=1
                        continue
                    missing(h,xi,delta,mixed)
                    outer+=1
                    exact+=2*xi==delta
                    for xb in range(xi):
                        missing(h,xi,xb,mixed)
                        inner+=1
                        opposite+=xb==0 and bool(mixed)
    print('outer, inner, equality (2xi=delta), charged antipodes, small:',outer,inner,exact,opposite,small)

def spaced(h,eta,w=()):
    if len(w)>=7:
        yield w
    low = w[-1]+eta if w else 0
    high = min(h-1,w[0]+h-eta) if w else h-1
    for x in range(low,high+1):
        yield from spaced(h,eta,w+(x,))

def cycle():
    fixtures = equal = overlaps = doublecharge = realized = 0
    for h,gamma in ((18,1),(20,1),(22,1),(24,1),(26,1),(30,2),(32,2),(36,2)):
        eta = 2*gamma
        for B in spaced(h,eta):
            b = len(B)
            gaps = [(B[(j+1)%b]-u)%h for j,u in enumerate(B)]
            g = b-gaps.count(eta)
            g2 = gaps.count(2*eta)
            assert min(gaps)>=eta
            near2 = sum(sep(u,v,h)==2*eta for u,v in combinations(B,2))
            assert near2<=b-g+g2
            if 2*g<b:
                assert near2>0
                realized += 1
            M = set(B)
            # Take all possible outer rays, even ignoring A-A separations.
            A = [u for u in range(h) if min(sep(u,v,h) for v in B)>=gamma]
            for omega in range(3*gamma+1,5*gamma):
                Q = R = 0
                charged=set()
                for u in A:
                    for e in (-1,1):
                        p,q = (u+e*gamma)%h,(u+e*omega)%h
                        Q += p in M
                        R += q in M
                        if p in M and q in M:
                            assert (p,q) not in charged
                            assert all((p+e*j)%h not in M for j in range(1,omega-gamma))
                            assert eta<sep(p,q,h)<2*eta
                            doublecharge += (q,p) in charged
                            charged.add((p,q))
                assert Q+R<=2*len(A)+len(charged)
                assert len(charged)<=2*(g-g2)
                fixtures+=1
                equal+=len(charged)==2*(g-g2) and g!=g2
                overlaps+=len(charged)
    assert equal and overlaps and doublecharge and realized
    print('cyclic fixtures, sharp positive charge, overlaps, reverse uses, forced d2:',
          fixtures,equal,overlaps,doublecharge,realized)


def equilateral():
    # Actual configuration in Q(zeta_36), scaled for B radius 1.
    # Phi_36(X) = X^12 - X^6 + 1; monic reduction gives unique coordinates.
    def poly(terms):
        a=[0]*36
        for power,value in terms:
            a[power%36]+=value
        for j in range(35,11,-1):
            a[j-6]+=a[j]
            a[j-12]-=a[j]
        return tuple(a[:12])
    def times(u,v):
        return poly((i+j,p*q) for i,p in enumerate(u) if p
                    for j,q in enumerate(v) if q)
    def C(k):
        return poly([(k,1),(-k,1)])
    def add(u,v):
        return tuple(x+y for x,y in zip(u,v))
    def sub(u,v):
        return tuple(x-y for x,y in zip(u,v))
    A=[(j,C(5)) for j in range(0,36,6)]
    B=[(j,poly([(0,1)])) for j in range(1,36,2)]
    def sq(p,q):
        i,r=p; j,s=q
        return sub(add(times(r,r),times(s,s)),times(times(r,s),C(i-j)))
    M=sub(C(0),C(2))
    T=sub(C(0),C(4))
    assert M!=T
    profile=[]
    for pairs in (combinations(A,2),combinations(B,2),((a,b) for a in A for b in B)):
        labels=[sq(p,q) for p,q in pairs]
        profile.append((labels.count(M),labels.count(T)))
    assert profile==[(0,0),(18,18),(12,0)]
    print('real 24-site fixture: (m,d2) counts (outer, inner, mixed):',profile)

local()
cycle()
equilateral()
