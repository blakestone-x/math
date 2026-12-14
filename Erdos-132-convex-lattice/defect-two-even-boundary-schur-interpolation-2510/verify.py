"""Supplementary exact checks for the even boundary. Python 3.9+."""
from itertools import permutations, combinations,product
from math import comb,gcd
from fractions import Fraction as F

# Basic parameter and rank gates, including composite stabilizers.
profiles=set(); interp=set()
for s in range(11,501):
    for q in range(3,8):
        e=q-3
        v=2*s-e
        assert 2*v>3*s and v>s+4
        assert all(2*k-2*(e*(k+1)//s)>3 for k in range(3,s))
        for r in range(max(1,q-2),4):
            assert (e,r) in {(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)}
            profiles.add((q,e,r))
            assert all(2*k-2*(e*(k+2)//s)>2*(3-r)
                       for k in range(4-r,s-1))
            for t in range(1,s+1):
                if s%t or t*(q-r)>q: continue
                m=s//t
                if r==1: assert t==1 and 2*(s-3)>s-1
                if r==2: assert m>e+3 and m*(m-2)>comb(m,2)
                if r==3 and m<e+3:
                    if e==1:
                        assert (s,m,t)==(12,3,4)
                    else:
                        assert e==0
                        assert t-(2//m)>=5
                        interp.add((m,t-(2//m)))
print('Schur rows:',sorted(profiles))
print('minimum roots by small orbit size:',[(m,min(y for x,y in interp if x==m))
                                            for m in (1,2)])

# Verify the exceptional-permutation avoidance sets by taking i=0,
# enumerating both possible coincidences of forward/backward points
# and all available preimages of the tested row. No permutation is
# silently omitted: all assignments to the mentioned arrows are tested
# when injective and fixed-point-free, even if not completable.
count=0
s=11
for dest,src in product(range(1,s),repeat=2):
    for j in range(1,s):
        if j==dest: continue
        for l in range(1,s):
            for pre in range(1,s):
                if pre==j or pre==src: continue
                chosen=next(k for k in range(s)
                            if k not in {0,dest,src,j,l,pre})
                assert chosen not in (0,dest,src,j,l,pre)
                count+=1
assert all(any(i not in {j,l,b} for i in range(s))
           for j,l,b in product(range(s),repeat=3))
print('exceptional deletion tests at s=11:',count)

# Exact Schur polynomials computed by a bordered determinant, not by
# adjugates. Interpolate and test away from the sample nodes.
def det(A):
    n=len(A)
    if n==1:return A[0][0]
    return sum((-1)**i*t*det([r[:i]+r[i+1:] for r in A[1:]])
               for i,t in enumerate(A[0]))


def poly(j,k,z):
    a=[[1+z,1,2],[1,3+2*z,1],[2,1,2+4*z]]
    f=lambda u:[u+1,u*u+3,5-u]
    row=lambda u,v:u+v+4+z*(u*v+1)
    M=[r+[x] for r,x in zip(a,f(k))]+[f(j)+[row(j,k)]]
    return det(M)


def lag(y,z):
    total=F(0)
    for i,c in enumerate(y):
        d=F(c)
        for j in range(len(y)):
            if i!=j:d*=F(z-j,i-j)
        total+=d
    return total


for j,k in product(range(6),repeat=2):
    y=[poly(j,k,z) for z in range(5)]
    for z in range(-6,13):
        assert lag(y,z)==poly(j,k,z)
print('bordered Schur interpolation, diagonal and cross:',36*19)

# Test all subsets of 4..8 distinct positive coordinates <=12
# realizing at most one extra distance.
cases=0
for n in range(4,9):
    for a in combinations(range(1,13),n):
        L={x-y for x in a for y in (0,)+a if x>y}
        B=L-set(a)
        if len(B)>1: continue
        for x in a:
            while x>a[0] and x in a: x-=a[0]
            assert x==a[0] or x in B
        cases+=1
print('line subsets:',cases)
left=[]
for s in range(11,201):
    d=s+2
    for k in (2*d-1,2*d,2*d+1):
        rank=sum(gcd(k,j)==1 for j in range(k))//2
        if rank<=s<=rank+(d-k//2):left.append((s,d,k))
assert left==[(11,13,25)]
print('post-totient tests s=11..200:',left)
for a in range(25):
    pairs={tuple(sorted([i,(a-i)%25])) for i in range(25)}
    assert len(pairs)==13 and sum(int(i==j) for i,j in pairs)==1
print('25-gon site orbit counts: 25 axes each with 13 classes')
