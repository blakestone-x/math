"""Exact cross-ratio fingerprints; verifies trivial stabilizer for all primes >29."""
from fractions import Fraction as F
from itertools import combinations
v=[(1,2),(1,-2),(-1,3),(-1,0),(0,-3)]
def det(x,y): return x[0]*y[1]-x[1]*y[0]
def cr(w):
    a,b,c,d=w
    return F(det(a,c)*det(b,d),det(a,d)*det(b,c))
def inv(t): return (t*t-t+1)**3/(t*t*(1-t)**2)
ts=[cr([u for j,u in enumerate(v) if j!=i]) for i in range(5)]
js=list(map(inv,ts))
assert ts==[F(2,3),F(-2,3),F(-1),F(5),F(-5)]
assert js==[F(343,36),F(6859,900),F(27,4),F(9261,400),F(29791,900)]
def smooth(n):
    n=abs(n)
    for q in [2,3,5,7,11,13,17,19,23,29]:
        while n%q==0 and n>0:n//=q
    return n==1
assert all(smooth(det(x,y)) for x,y in combinations(v,2))
for i,j in combinations(range(5),2):
    d=js[i]-js[j]
    assert d and smooth(d.numerator) and smooth(d.denominator)
    print("J",i+1,"- J",j+1,"=",d)
print("all five distinct projective fingerprints for prime p>29")

# Independently evaluate all linear coefficient terms at p=61 (no projective
# stabilizer assumption used in this direct computation).
p=61
H={x*x%p for x in range(1,p)}
assert 3 in H and 5 in H and 2 not in H and pow(5,30,p)==1 and pow(5,15,p)==p-1
# Here c=i. Store signs only: every derivative summand contains four i's.
scalars={pow(5,k,p):(-1)**k for k in range(30)}
assert set(scalars)==H
A={((q*w[0])%p,(q*w[1])%p):s for w in v[:4] for q,s in scalars.items()}
assert len(A)==4*len(H)
assert all(A[(-r[0]%p,-r[1]%p)]==-s for r,s in A.items())
from math import prod
terms=[]
for j,(a,b) in enumerate(v):
    for sign in [1,-1]:
        target=(sign*v[4][0]%p,sign*v[4][1]%p)
        for x0 in range(p):
            for x1 in range(p):
                if b:
                    u=(x0,x1); v0=tuple((target[i]-a*u[i])*pow(b,-1,p)%p for i in (0,1))
                else:
                    v0=(x0,x1); u=tuple(target[i]*pow(a,-1,p)%p for i in (0,1))
                k=prod(A.get(tuple((c*u[i]+d*v0[i])%p for i in (0,1)),0)
                       for m,(c,d) in enumerate(v) if m!=j)
                if k:terms.append((j+1,sign,u,v0,k))
assert terms==[(5,1,(1,0),(0,1),1),(5,-1,(p-1,0),(0,p-1),1)]
print("direct p=61 gradient support",terms)
