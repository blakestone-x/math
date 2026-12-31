from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import gcd, prod

# Complete-period empirical root-label configurations versus CRT model,
# including shared factors, nonlinear factors and differing active windows.
cases=[
    (((0,1),(1,1),(2,1)), ((1,1,0),(0,1,1),(1,0,1))),
    (((-1,0,1),(1,0,1),(0,1)), ((2,0,1),(1,2,0),(0,1,3))),
    (((1,1,1),(1,1),(2,1)), ((1,2,0),(2,0,1),(0,1,1))),
]
def ev(poly,n):
    return sum(a*n**i for i,a in enumerate(poly))
crt_checks=0
for factors,B in cases:
    for ps in [(5,7),(7,11),(11,13),(5,7,11)]:
        # Exclude primes where distinct factors collide or root isn't simple.
        roots={}
        ok=True
        for p in ps:
            roots[p]={}
            for r in range(p):
                js=[j for j,f in enumerate(factors) if ev(f,r)%p==0]
                if len(js)>1: ok=False;break
                if js: roots[p][r]=js[0]
            if not ok:break
        if not ok:continue
        for mode in (False,True):
            for phase in (0,1,2):
                active={(p,i):((p+i+phase)%3!=0) for p in ps for i in range(len(B))}
                # independent CRT convolution of root contributions
                theory={tuple(0 for _ in B):F(1)}
                M=prod(ps)
                for p in ps:
                    local=Counter()
                    for residue in range(p):
                        j=roots[p].get(residue)
                        v=tuple((B[i][j] if mode else int(B[i][j]>0)) if j is not None and active[p,i] else 0 for i in range(len(B)))
                        local[v]+=1
                    nxt=Counter()
                    for x,w in theory.items():
                        for y,c in local.items():nxt[tuple(a+b for a,b in zip(x,y))]+=w*F(c,p)
                    theory=nxt
                empirical=Counter()
                for n in range(M):
                    tot=[0]*len(B)
                    for p in ps:
                        for i,row in enumerate(B):
                            if not active[p,i]:continue
                            # Direct polynomial factor product divisibility, or weighted number
                            # of dividing factors (the Hensel approximation excludes extra powers).
                            if mode:
                                tot[i]+=sum(e for e,f in zip(row,factors) if e and ev(f,n)%p==0)
                            else:
                                val=prod(ev(f,n)**e for f,e in zip(factors,row) if e)
                                tot[i]+=int(val%p==0)
                    empirical[tuple(tot)]+=1
                assert {x:F(v,M) for x,v in empirical.items()}==theory
                crt_checks+=1
print('Exact polynomial shared-root CRT laws:',crt_checks)

# Laurent convolution gcd criterion, exhaustive small coefficient families.
checks=0
for q in range(2,10):
    for W1 in product(range(1,q+1),repeat=2):
        for W2 in [(1,), (2,), (3,), (q,)]:
            if gcd(q,*W1,*W2)!=1: continue
            for T in product(range(q),repeat=3):
                if not any(T):continue
                def convol(W):
                    C=[0]*(len(T)+len(W)-1)
                    for i,t in enumerate(T):
                        for j,w in enumerate(W):C[i+j]=(C[i+j]+t*w)%q
                    return C
                assert any(convol(W1)) or any(convol(W2))
                checks+=1
print('Exact weighted orbit convolution checks:',checks)

# Distinct affine triangle, with literal prime counts.
checks=0
for n in range(1,250):
    vals=[(2*n+3)**2-1,(n+1)**2-1,(2*n+1)**2-1]
    assert vals==[4*(n+1)*(n+2),n*(n+2),4*n*(n+1)]
    for p in (3,5,7,11,13,17,19,23,29,31):
        assert sum(v%p==0 for v in vals)%2==0
        def val(x):
            a=0
            while x%p==0:a+=1;x//=p
            return a
        assert sum(val(v) for v in vals)%2==0
        checks+=1
print('Nonproportional affine triangle parity checks:',checks)
print('PASS')
