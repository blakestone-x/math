"""Independent exact checks for the energy correction. Python 3.9+, no geometry oracle."""
from itertools import product
from collections import Counter
from math import prod

# Maximize off-radius energy with at most t objects, capacity four per bin.
best = [0]
for t in range(1,2049):
    best.append(max(best[t-j]+j*j for j in range(1,min(t,4)+1)))
    b=t%4
    assert best[-1] == 4*t-b*(4-b)
    n=t+2
    assert best[-1]+(n+2)**2 == n*n+8*n-4-b*(4-b)
print("two-pin packing instances:",len(best)-1)

# Verify principal deficit and monotonicity for all q in moderate ranges.
tests=0
for m in range(2,65):
    M=m*(m-1)
    for s in (M+1,100*M**2):
        old=None
        for q in range(M+1):
            A=(s+q)**2+2*M*((m-1)*s-q)
            U=s*s+2*m*M*s-M*M
            assert U-A==(M-q)*(2*s-(M-q))
            if old is not None: assert old<A
            old=A
            tests+=1
print("principal-union q comparisons:",tests)

# Enumerate the signed coefficient box, not the j lattice.  For each image
# slope use intersection of half-open translated integer rows, including
# negative slopes. L_p are found directly from the integer inequality.
profiles=coeffs=0
for m,k in product(range(2,11),(4,5,8,11)):
    ps=[p for p in range(2,m+1) if all(p%d for d in range(2,p))]
    L=[]
    for p in ps:
        e=0
        while p**e < m**k: e+=1
        L.append(e)
    B=2*prod(p**e for p,e in zip(ps,L))
    J=k*m*m*B
    V={s*prod(p**e for p,e in zip(ps,f))
       for s in (-1,1) for f in product(*(range(h) for h in L))}
    assert len(V)==2*prod(L)
    coeffs+=len(V)
    for a in range(1-m,m):
        if not a: continue
        tally=0
        for v in V:
            w=a*v
            if w not in V: continue
            shift,rem=divmod(B*a*a,2*w)
            assert not rem
            tally+=max(0,min(J,J-shift)-max(0,-shift))
        assert k*tally>=(k-2)*len(V)*J
        profiles+=1
print("signed coefficients:",coeffs,"profile maps:",profiles)

# Concrete disjoint blocks for m=2, k=4. Encode u=(p+q sqrt(2))/32.
# Collect exact squared-distance labels minus T^2, scaled by 32.
B=32
blocks=3
U={(v*(z*B+j),v*B) for z in (0,16,32)
   for v in (-8,-4,-2,-1,1,2,4,8) for j in range(512)}
assert len(U)==blocks*4096
bins=Counter()
for a in (-1,1):
    for p,q in U:
        bins[(2*a*p+B,2*a*q)]+=2
n=4*len(U)+2
assert sum(bins.values())==n-2 and max(bins.values())==4
assert sum(bins[2*p,2*q] for p,q in U)>=2*len(U)
print("two-pin signed sample n:",n,"off-profile energy:",sum(c*c for c in bins.values()))
