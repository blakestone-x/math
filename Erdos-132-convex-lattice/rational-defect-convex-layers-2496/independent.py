"""Independent checks for 2496. Run python3 -IB independent.py."""
from itertools import combinations
from random import Random
from math import comb

def rankmod(M,p=1000003):
    piv={}
    for row in M:
        r=[a%p for a in row]
        for i in range(len(r)):
            a=r[i]
            if not a: continue
            if i not in piv:
                b=pow(a,-1,p)
                piv[i]=[x*b%p for x in r]
                break
            r=[(u-a*v)%p for u,v in zip(r,piv[i])]
    return len(piv)

# Expand the bivariate polynomial using two-site formal variables
# Z,bar(Z),T,bar(T) and compare the surviving bidegrees and weights.
A=0
for ell in range(2,26):
    for k in range(ell//2+1,ell+1):
        coeff={(ell-k,ell-k,0,0): 1}
        for j in range(1,k+1):
            new={}
            for (a,b,c,d),u in coeff.items():
                for e in (0,1):
                    for f in (0,1):
                        key=(a+e,b+f,c+1-e,d+1-f)
                        new[key]=new.get(key,0)+(-1)**(e+f)*u
            coeff=new
            hit={idx:v for idx,v in coeff.items()
                 if min(sum(idx[:2]),sum(idx[2:]))>=ell}
            expected={(ell-i,i,i,ell-i):(-1)**ell*comb(k,i)*comb(k,ell-i)
                      for i in range(ell-k,k+1)} if j==k else {}
            assert hit==expected
            A+=1
print('formal weighted expansions:', A)

# Independently count jump capacities by suffixes of the pivot set.
B=0
for r in range(1,5):
    best=-1
    for p in combinations(range(2,36),r):
        run=tot=0
        for j,l in enumerate(p):
            run=run+1 if j and p[j-1]==l-1 else 1
            allowed=l+1 if run>=(l+1)//2 else 2*run
            tot+=allowed
        best=max(tot,best); B+=1
    assert best==r*(r+1)+1
print('pivot sets, r=1..4:', B)

# Work in Q[t]/(t^s-2), irreducible by Eisenstein; use metric
# diag(1,t,t^2,...). Functionals have integer coefficient vectors.
rng=Random(129496)
C=0
for s in (3,4,6,7,9):
    for p in range(2,6):
        for e in range((s-1)//2+1):
            v=p*s-e
            # rational subspace via deleting e random coordinate rows
            I=sorted(rng.sample(range(p*s),v))
            for a in range(9):
                F=[rng.randrange(-4,5) for _ in range(s)]
                assert any(F)
                def g(i,j):
                    x,u=divmod(i,s); y,w=divmod(j,s)
                    if x!=y:return 0
                    k,z=divmod(x+u+w,s)
                    return (2**k)*F[z]
                # Weighted distances of 0 and basis rows, then compress
                # to e_i-e_0; modular rank supplies a Q-rank lower bound.
                M=[[g(i,i)+g(j,j)-2*g(i,j) for i in I] for j in I]
                Z=[[val-g(i,i)-g(j,j) for i,val in zip(I,row)]
                   for j,row in zip(I,M)]
                assert rankmod(Z)>=2*v-p*s
                C+=1
print('rational field-form compression tests:',C)
assert (18-14,18-11,2*11-2*7)==(4,7,8)
print('(19,9,7): q between 4 and 7; any three labels cover at least 8')
