"""Exact arithmetic for 2208: rational guards and all 21 squared lengths.
Standard library only. Integer tuples are coefficients modulo p^4-p^3-3p^2-p+1.
"""
from fractions import Fraction as F
from itertools import combinations
from math import factorial

assert F(36,25) < 3*F(56,100)
assert F(8,10)*F(124,100) > F(995,1000)**2
assert F(782,1000)**2 > F(61,100)
assert 2*F(782,1000)*F(205,2195) < F(148,1000) < 1-F(782,1000)
assert F(3,2)**2 > 2  # 1+1/sqrt(2) < sqrt(3)
for x,bound in ((F(585,1000),F(5,6)), (F(410,1000),F(11,12))):
    assert sum((-1)**j*x**(2*j)/factorial(2*j) for j in range(4)) > bound
assert 4*F(585,1000)+2*F(410,1000)>F(22,7)
lo,hi=F(422,1000),F(423,1000)
def f(x):
    return x**4-x**3-3*x*x-x+1
assert f(lo)>0>f(hi) and 4*hi**3<1
assert F(64,100)**2 < lo < hi < F(66,100)**2
assert F(86,100)**2 < F(3,4) < F(87,100)**2
assert hi+hi**2<1 and lo*lo+2*lo>1 and hi<F(1,2)
assert F(23,100)**2+F(1,4)<lo and hi**2<F(1,4)
assert 1-2*hi**2>0
print("rational guards and quartic isolation: passed")

class Ring(tuple):
    def __new__(cls,c):
        v=list(c) if isinstance(c,tuple) else [c]
        v+=[0]*(7-len(v))
        for j in range(6,3,-1):
            for k,a in enumerate((-1,1,3,1)):
                v[j-4+k]+=a*v[j]
        return tuple.__new__(cls,v[:4])
    def __add__(self,y):
        return Ring(tuple(u+v for u,v in zip(self,Ring(y))))
    __radd__=__add__
    def __neg__(self):
        return Ring(tuple(-v for v in self))
    def __sub__(self,y):
        return self+-Ring(y)
    def __rsub__(self,y):
        return -self+y
    def __mul__(self,y):
        z=[0]*7
        for i,x in enumerate(self):
            for j,w in enumerate(Ring(y)):
                z[i+j]+=x*w
        return Ring(tuple(z))
    __rmul__=__mul__

p=Ring((0,1))
q=1-p-p*p
r=1+p-2*p*p
assert 3*q*q==p*r*r   # positive branches: sqrt(3) q = b r
# Scale coordinates by 2*b*q, encoding vertical coordinate divided by b.
u=p*r-2*p*q            # scaled a
pts={
    "P":(p*q,2*q), "U":(-p*q,Ring(0)), "Q":(q*(1-p*p),q*(1+p)),
    "V":(-p*q-u,q), "Z":(q*(1-p*p),q*(1-p)), "T":(-p*q,2*q),
    "R":(p*q,Ring(0)),
}
s=4*p*q*q
labels={}
for length,names in (
        (s*(1+p),"PU UQ QV VZ ZT TR"),(s,"PV VR PR UT UZ QT"),
        (s*(p+p*p),"PZ QR"),(s*p,"PT RU"),(u*u+p*q*q,"UV VT"),
        (s*p*p,"PQ QZ ZR")):
    for name in names.split():
        key=frozenset(name)
        assert key not in labels
        labels[key]=length
assert len(labels)==21
for x,y in combinations(pts,2):
    dx,dy=[a-b for a,b in zip(pts[x],pts[y])]
    assert dx*dx+p*dy*dy==labels[frozenset((x,y))]
print("all 21 squared distances: passed")
