"""Independent subdivision tests, including every degree-18 homogeneous basis term."""
from leb import split,bounds
from grid import F,X,B,D,target,prod
def value(poly,t):
    return sum(p*t**j for j,p in enumerate(poly))

for j in range(19):
    P=[F(i==j) for i in range(19)]
    left,right=split(P)
    for i in range(19):
        t=F(i)
        assert value(left,t)==(t/2)**j*(1+t/2)**(18-j)
        assert value(right,t)==(t+F(1,2))**j*F(1,2)**(18-j)
print("Monomial identities passed all 19 basis terms.")

def interpolation(x):
    return sum(abs(b**3/d)*prod(abs(x-u) for u in X if u!=t)
               for t,b,d in zip(X,B,D))/target(x)[1]**3
cells=bounds(4)
assert all(b==c for (_,b,_),(c,_,_) in zip(cells,cells[1:]))
assert len(cells)==320
for a,b,m in cells:
    assert a<b and max(interpolation(t) for t in (a,(a+b)/2,b))<=m
print("Bound checked at endpoints and midpoints of",len(cells),"pieces.")
