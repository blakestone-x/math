from collections import Counter
from itertools import combinations_with_replacement, permutations, product
from math import comb, factorial, prod
from fractions import Fraction as Q

def counts(n, masks):
    k=len(masks)
    cuts=[(0,)+c+(n,) for c in combinations_with_replacement(range(n+1),k-1)]
    A,P,N=Counter(),Counter(),Counter()
    for perm in permutations(range(1,n+1)):
        best=None
        for c in cuts:
            first=True
            for h in range(n+1):
                typ=[0]*(2*k)
                for j, mask in enumerate(masks):
                    lo,hi=0,n+1
                    for x in perm[c[j]:c[j+1]]:
                        if x<=h:
                            if not mask&1 or x<lo: break
                            lo=x
                            typ[2*j+1]+=1
                        else:
                            if not mask&2 or x>hi: break
                            hi=x
                            typ[2*j]+=1
                    else: continue
                    break
                else:
                    typ=tuple(typ)
                    A[typ]+=1
                    if first:
                        P[typ]+=1
                        first=False
                    if best is None or h<best[0]:
                        best=(h,typ)
        if best is not None: N[best[1]]+=1
    for typ, cnt in A.items():
        top, bottom=sum(typ[::2]),sum(typ[1::2])
        cols=[typ[2*j]+typ[2*j+1] for j in range(k)]
        assert cnt==factorial(top)*factorial(bottom)*prod(factorial(c) for c in cols)//prod(factorial(c)**2 for c in typ)
        sub=sum((Q(typ[2*j+1]**2,bottom*cols[j]) for j in range(k)
                 if masks[j]==3 and bottom and cols[j]),Q(0))
        assert P[typ]==cnt*(1-sub)
        assert N[typ]<=P[typ]
    return A,P,N

def score(counter,w):
    return sum(cnt*prod(x**a for x,a in zip(w,typ)) for typ,cnt in counter.items())

def series(n,a,b):
    U,V=sum(a),sum(b)
    shared=[x*y for x,y in zip(a,b) if x and y]
    H=[1]+[0]*(n//2)
    for x in shared:
        H=[sum(H[j]*comb(i,j)**2*x**(i-j) for j in range(i+1)) for i in range(len(H))]
    return sum(H[l]*comb(l+k,k)*comb(l+n-2*l-k,n-2*l-k)*U**k*V**(n-2*l-k)
               for l in range(n//2+1) for k in range(n-2*l+1))

checks=0
for k in range(1,4):
    for masks in product((1,2,3),repeat=k):
        if 3 not in masks: continue
        a=[j+3 if m&2 else 0 for j,m in enumerate(masks)]
        b=[k+2-j if m&1 else 0 for j,m in enumerate(masks)]
        w=[x for pair in zip(a,b) for x in pair]
        Qb=sum(b[j] for j in range(k) if masks[j]==3)
        last=0
        for n in range(7):
            A,P,N=map(lambda c:score(c,w),counts(n,masks))
            assert A==series(n,a,b)
            assert P==A-Qb*last and N<=P
            last=A
            checks+=1
        if k==3 and masks==(3,3,3): assert (A,P,N)==(65284588,25245100,3145465)
assert checks==175
print("175 exact factorial, positional-type, weighted-ledger and generating-series checks passed.")
