"""Independent exact stress checks for reciprocal radii and adaptive quotas.
These are finite diagnostics, not a proof. Python standard library only.
"""
from itertools import product, permutations, combinations
from collections import Counter,defaultdict
from fractions import Fraction as F
from math import isqrt
if not __debug__: raise RuntimeError("assertions required")

def mul(z,w):
    a,b=z;c,d=w
    return a*c-b*d,a*d+b*c
def sub(z,w): return z[0]-w[0],z[1]-w[1]
def dot(z,w): return z[0]*w[0]+z[1]*w[1]
def det(z,w): return z[0]*w[1]-z[1]*w[0]
def norm(z): return dot(z,z)
def dist(z,w): return norm(sub(z,w))
def scale(k,z): return k*z[0],k*z[1]

# Each test really realizes a whole common record, including cases with
# a zero entry or a reflected shape. Ties can satisfy both order filters.
P=[(x,y) for x,y in product(range(-5,6),repeat=2) if x*x+y*y==25]
assert len(P)==12
A=(2,-5)
tests=Counter()
for a,b in product(range(1,5),repeat=2):
    for idx in range(0,12,2):
        V=P[idx:]+P[:idx]
        for i,j,k in permutations(V[:5],3):
            if not det(sub(j,i),sub(k,i)): continue
            T=[i,j,k]
            for flip in (1,-1):
                # Use a nonunit Gaussian integer: both data sets are
                # scaled by 5, with only the second one rotated.
                U=lambda z:mul((3,4),(z[0],flip*z[1]))
                X=[sub(scale(5*b,x),A) for x in T]
                Y=[sub(scale(a,U(x)),A) for x in T]
                congruent=all(dist(X[r],X[s])==dist(Y[r],Y[s]) for r,s in combinations(range(3),2))
                for v in V:
                    z=sub(scale(5*a,v),A); w=sub(scale(b,U(v)),A)
                    B=[dist(x,z) for x in X]; C=[dist(y,w) for y in Y]
                    assert B==C
                    O=scale(-1,A)
                    u=dist(X[0],O)-dist(z,O)
                    v0=dist(Y[0],O)-dist(w,O)
                    assert u==-v0 and (u*v0>=0)==congruent
                    tests['tie' if u==0 else 'strict']+=1
                    tests['zero entries']+=int(0 in B)
print("Reciprocal records:",sorted(tests.items()))

# 256 distinct Gaussian integer directions of the same length, used to
# create repeated oriented choices on each of 32 shells. Any off-center
# circle meets each shell at most twice, hence 256 is a true circle cap.
rays={(1,0),(0,1),(-1,0),(0,-1)}
for x,y in [(1,2),(2,3),(1,4),(2,5),(1,6),(4,5)]:
    rays={mul(z,(x,t*y)) for t in (-1,1) for z in rays}
assert len(rays)==256 and len(set(map(norm,rays)))==1
s=32
base=[(6*j,j*j%11) for j in range(1,s+1)]
assert len(set(map(norm,base)))==s
S=[tuple(mul(z,x) for x in base) for z in sorted(rays)]
assert len({v for group in S for v in group})==len(S)*s
cap=(16*len(rays)+s*s-1)//(s*s)
reserved=s//8
free=[list(G[reserved:]) for G in S]

def key(i,u,v):
    d,e=sub(u,i),sub(v,i)
    return norm(d),dot(d,e),det(d,e),dot(d,i),det(d,i)
used=set(); total=Counter(); rings=defaultdict(Counter); filtered=defaultdict(Counter)
over=0; satmax=0
# Interlace assignments across groups. Prefer previously used choices
# whenever they are not yet saturated.
for t in range(reserved):
    for j,G in enumerate(S):
        i=G[t]
        options={key(i,u,v):(u,v) for u,v in permutations(free[j],2)}
        assert len(options)==len(free[j])*(len(free[j])-1)>=s*s//4
        sat=sum(c==cap for c in rings[norm(i)].values())
        satmax=max(satmax,sat)
        assert sat<=s*s//16
        over+=sum(total[K]>=cap for K in options)
        candidate=min((K for K in options if total[K]<cap),key=lambda K:(-total[K],K))
        u,v=options[candidate]
        assert not (used&{i,u,v})
        used.update((i,u,v))
        free[j].remove(u);free[j].remove(v)
        total[candidate]+=1; rings[norm(i)][candidate]+=1
        # A downstream deletion followed by retaining one oriented shape.
        if j%3:
            filtered[candidate[:3]][candidate[3:]]+=1
        aa,bb,cc,dd,ee=candidate
        assert dd*dd+ee*ee==aa*norm(i)
assert len(used)==3*len(rays)*reserved
assert max(total.values())==cap and over>0
assert max(max(c.values()) for c in filtered.values())<=cap
print("Adaptive assignments, quota, peak saturated labels, unavailable choices:",
      sum(total.values()),cap,satmax,over)

# Reconstruct powers from raw count S. Each tuple is (B,m,r,R)
# before dividing by r*m^3 and applying both support bounds.
raw=[(1,1,2,0),(F(1,2),1,F(5,2),0),(0,1,1,2),(0,F(7,6),2,F(1,2))]
x,z=F(13,48),F(1,48)
R=max(F(2,3),F(3,4)-2*z)
net=[]
for b,m,r,t in raw:
    assert 0<=r-1<=2
    power=m+r-4
    B=b+2-F(r-1,2)
    s=2-F(r-1,2)
    q=6-(r-1)-power
    n=power+R*t
    assert q<=4*B and B>0
    net.append(B*x+s*z+n)
assert net==[F(-7,24),0,0,F(-1,24)]
assert F(1,20)>z and x/4<F(1,12) and x+z<F(1,3)
assert 1-x/4==F(179,192) and (x/5)*F(5,4)==x/4
assert all(64*(k+1)+56<=256*k for k in range(1,65))
assert 32*11+156<=512
assert (9-3+14*F(4,3))/2<13
print("Normalized frame powers:",", ".join(map(str,net)))
print("Class and prefix exponents:",R,1-x/4,x,x/5)

