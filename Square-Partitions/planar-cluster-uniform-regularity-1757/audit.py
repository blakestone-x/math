"""Finite stress tests for signs/constants and plane-forest separation.
Not a proof of any limiting or uniform assertion.  Python 3.10+.
"""
from fractions import Fraction as F
from functools import cache
from itertools import combinations, product
from math import comb
if not __debug__: raise RuntimeError('enable assertions')

# Junction velocity (1/sqrt(3),-1) normalized by outward normals.
# Check dot products as rational multiples of 1 and 1/sqrt(3).
assert F(1,2)+F(1,2)==1
assert F(1,2)-F(3,2)==-1
assert F(1,2)-F(1,2)==0 # cross product with third outgoing tangent
assert F(7,5)**2<2
assert F(101,100)-F(7,50)<(F(187,100)/2)**2

# Signed second variation on oriented edge, including tangential endpoint.
n=0
for k,u,w,du,dw in product(range(-3,4),repeat=5):
    dnormal=du-k*w
    dtangent=dw+k*u
    area=u*dtangent-w*dnormal
    q=dnormal**2-k*area
    assert q==du**2-k*k*u*u-k*(u*dw+w*du)
    n+=1
print('signed edge identities',n)
# Product of two gradients: mixed pressure determinant.
def det(a,b,c,d): return a*d-b*c
n=0
for a,b,c,d,e,f,g,h in product(range(-1,2),repeat=8):
    mixed=det(a+e,b+f,c+g,d+h)-det(a,b,c,d)-det(e,f,g,h)
    assert mixed==a*h-b*g-c*f+d*e
    n+=1
print('mixed cofactor identities',n)

@cache
def forests(n):
    # Every block of circularly ordered boundary leaves specifies
    # one tree.  Choose the first block; the intervening gaps carry
    # independent smaller noncrossing forests.  Exclude singleton trees.
    if n==0: return ((),)
    if n==1: return ()
    ans=[]
    for k in range(1,n):
        for r in combinations(range(1,n),k):
            coords=(0,)+r+(n,)
            gaps=tuple((i+1,j-i-1) for i,j in zip(coords,coords[1:]))
            if any(length==1 for start,length in gaps): continue
            for seq in product(*(forests(length) for start,length in gaps)):
                rest=tuple(tuple(x+start for x in block)
                           for (start,_),f in zip(gaps,seq) for block in f)
                ans.append((coords[:-1],)+rest)
    return tuple(ans)

cases=pairs=separated=0
for n in range(2,15):
    # Independent count via exclusion of singleton blocks from Catalan.
    assert len(forests(n))==sum((-1)**j*comb(n,j)*(comb(2*n-2*j,n-j)//(n-j+1))
                                for j in range(n+1))
    for part in forests(n):
        cases+=1
        # Each tree induces one signature coordinate, its sector.
        signature=[tuple(sum(x<=i for x in block)%len(block) for block in part)
                   for i in range(n)]
        # Euler count of regions of the embedded forest within the disk.
        assert len(set(signature))==1+n-len(part)
        masks=tuple(sum(1<<i for i in block) for block in part)
        for i,j in combinations(range(n),2):
            arc=(1<<(j+1))-(1<<(i+1))
            sep=any((m&arc) and (m&~arc) for m in masks)
            assert sep==(signature[i]!=signature[j])
            pairs+=1
            separated+=int(sep)
print('through 14 leaves: forest partitions',cases,'gap pairs',pairs,'separated',separated)
print('PASS')
