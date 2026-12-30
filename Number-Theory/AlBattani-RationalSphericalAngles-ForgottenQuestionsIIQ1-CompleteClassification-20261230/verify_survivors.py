"""Integer-only cyclotomic verification and original-domain classification."""
from math import gcd
from itertools import product
from pathlib import Path
Ns=(5880,6720,8400,10080)
expected_counts={
5880:(175370088,343417,20,18),
6720:(237891730,526181,20,18),
8400:(383346730,1030452,20,18),
10080:(622559752,1931095,20,18)}
E=[(0,0,0,1),(0,0,0,-1),(1,-1,0,0),(-1,1,0,0),(1,1,0,0),(-1,-1,0,0)]+[(a,b,c,0) for a,b,c in product((-1,1),repeat=3)]
C=[4,4,-2,-2,2,2]+[-1]*8
def exact(v):
    # Phi_24(T)=T^8-T^4+1. Negatives exponent reduce mod 24.
    f=[0]*24
    for e,c in zip(E,C):f[sum(a*b for a,b in zip(e,v))%24]+=c
    for i in range(23,7,-1):
        a=f[i];f[i]=0;f[i-4]+=a;f[i-8]-=a
    return not any(f)
canonical=None
for N in Ns:
    L=Path(f'sweep-{N}.out').read_text().splitlines()
    summary=next(l.split() for l in L if l.startswith('N '))
    assert tuple(int(summary[summary.index(k)+1]) for k in ('tries','first','second','distinct'))==expected_counts[N]
    S=set()
    for l in L:
        if l.startswith('survivor '):
            _,n,*v=l.split(); assert int(n)==N
            v=tuple(map(int,v))
            assert all((24*x)%N==0 for x in v)
            v=tuple(24*x//N for x in v)
            assert exact(v)
            S.add(v)
    assert len(S)==18
    if canonical is None:canonical=S
    else:assert S==canonical
print('Distinct canonical tuples in units of 15 degrees:',sorted(canonical))
out=set()
for v in canonical:
    for k in range(24):
        if gcd(k,24)!=1:continue
        a,b,c,d=(k*x%24 for x in v)
        for s in (-1,1):
            aa,bb=s*a%24,s*b%24
            for a1,b1 in ((aa,bb),(bb,aa)):
                a1=a1-24 if a1>12 else a1
                b1=b1-24 if b1>12 else b1
                c1=min(c,24-c);d1=min(d,24-d)
                if -6<a1<6 and -6<b1<6 and 0<c1<12 and 0<d1<12:
                    out.add((a1,b1,c1,d1))
                    assert exact((a1,b1,c1,d1))
expected={(s*3,0,c,d) for s in (-1,1) for c,d in ((3,4),(9,8))}
expected|={(b,a,c,d) for a,b,c,d in expected.copy()}
expected|={(s*3,t*3,6,4 if s==t else 8) for s,t in product((-1,1),repeat=2)}
assert out==expected
print('All nontrivial in-domain solutions in degrees:')
for v in sorted(out):print(*(15*x for x in v))
print('PASS')
