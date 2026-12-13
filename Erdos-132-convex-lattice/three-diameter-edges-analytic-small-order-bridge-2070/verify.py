"""Exact rational diagnostics for the algebra and both sides of the split.
Use python3 verify.py with assertions on. The proof, not sampling,
establishes the critical radius argument and the contact bound.
"""
from fractions import Fraction as F

assert __debug__
lo, hi=F(1732,1000), F(1733,1000)
assert lo**2 < 3 < hi**2
D=F(13,12)
assert 2-hi == F(267,1000)
assert 2*D-lo < F(435,1000)
assert D*D-1 < F(174,1000)
assert lo*F(267,1000) > 2*F(174,1000)
u=F(435,1000)
small=(lo-F(174,1000)/u)/u
assert small>3
c=F(216,1000)
assert D-hi/2>c and 2/lo-lo/2<F(1,2)
large=c/2+1/(8*c)
assert large<F(69,100) and F(69,100)**2+F(69,100)<D*D
print("low-D strict coefficient lower bound:",small)
print("high-D strict threshold upper bound:",large)

# Coordinates in the exact triangular lattice over Q, T=(0,0),
# V=(1,0), P'=(0,1). This checks identities, not realizability.
def norm(x):
    return x[0]**2+x[0]*x[1]+x[1]**2
def vec(x,y):
    return (x[0]-y[0],x[1]-y[1])
def step(o,v,t):
    return (o[0]+t*v[0],o[1]+t*v[1])
def dist2(x,y):
    return norm(vec(x,y))
T=(F(0),F(0)); V=(F(1),F(0)); H=(F(0),F(1))
count=0
for n in range(5,31):
    for h in range(1,n):
        for j in range(1,n):
            P=F(h,n),-F(j,n)
            a2=dist2(P,T); b2=dist2(P,V); p=dist2(P,H)-1
            if not (0<a2<1 and 0<b2<1 and 0<p<F(1,3)):
                continue
            U=step(H,vec(P,T),p/a2)
            Q=step(H,vec(P,V),p/b2)
            assert dist2(P,U)==dist2(P,Q)==1
            assert dist2(T,U)==dist2(V,Q)==1+p
            assert dist2(U,Q)==p*p/(a2*b2)
            assert dist2(T,Q)==1-p*(1-a2)/b2
            assert dist2(U,V)==1-p*(1-b2)/a2
            assert min((1-a2)/b2,(1-b2)/a2)<3
            d2=max(dist2(T,Q),dist2(U,V),dist2(U,Q))
            assert d2>=1+p or d2>=(1+p-d2)**2
            assert 1-d2<3*p
            count+=1
assert count>0
print("exact triangular-coordinate identity samples:",count)
