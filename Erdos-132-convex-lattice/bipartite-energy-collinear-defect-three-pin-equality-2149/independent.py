"""Independent actual-coordinate test for the equilateral equalities.
Cartesian coordinates are (x+X sqrt(3), sqrt(3)*(y+Y sqrt(3))).
All arithmetic, including deduplication and lengths, is exact.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import product

P=[(Q(0),Q(0)), (Q(1),Q(0)), (Q(1,2),Q(1,2))]
def rational(t):
    return ((1-3*t*t)/(1+3*t*t),2*t/(1+3*t*t))
def orbit(x,y,T,radical=False):
    assert (x*x+3*y*y)*(3 if radical else 1)==1
    out=set()
    for _ in range(6):
        for a,b in P:
            for yy in (y,-y):
                item=((a,T*x,b,T*yy) if radical else (a+T*x,0,b+T*yy,0))
                out.add(item)
        x,y=(x-3*y)/2,(x+y)/2
    return out
def norm(point,pin):
    x,X,y,Y=point
    a,b=pin
    x-=a; y-=b
    return x*x+3*X*X+3*y*y+9*Y*Y,2*x*X+6*y*Y
def tally(points):
    return Counter(norm(q,p) for q in points for p in P)
families=0
for a in [Q(1,17),Q(1,4),Q(1,2),Q(1,5),Q(2,5),Q(1,10)]:
    x,y=rational(a)
    T=1/(2*x)
    key=(T*T,0)
    special=orbit(x,y,T)
    fixed={q for q in special if sum(norm(q,p)==key for p in P)==2}
    exceptional=orbit(Q(1,2),Q(1,6),T,True)
    assert (len(special),len(fixed),len(exceptional))==(30,6,18)
    ordinary=set()
    for j in range(11):
        for e,f in product(range(2),repeat=2):
            pts=ordinary|(special if e else fixed)|(exceptional if f else set())
            n=len(pts)
            assert n==6+24*e+18*f+36*j
            hist=tally(pts)
            assert (0,0) not in hist and hist[key]==n+6
            assert sum(c*c for c in hist.values())==n*n+36*n-90
            del hist[key]
            assert sorted(hist.values())==[3+6*e]*2+[12]*(6*j+3*f+3*e)
            families+=1
        zw=rational(Q(1,110+j))
        ordinary|=orbit(*zw,T)
print("equilateral coordinate equalities:",families)

# Check the affine word assertion by direct, unnormalized compositional
# multiplication, including the negative slope and lambda=2.
def compose(t,u):
    a,b=t; c,d=u
    return a*c,a*d+b
def inv(t):
    a,b=t
    return 1/a,-b/a
def F(x):
    return (x,x*x/2)
rows=0
for L in range(2,25):
    for s in range(1,1+L//2):
        l,u=Q(L),Q(s)
        A=compose(F(-l),inv(F(-u)))
        B=compose(F(u-l),inv(F(u)))
        h=compose(compose(A,B),inv(compose(B,A)))
        assert h==(1,(2*l/u-1)*l*(l-u)/2)
        z={(Q(1),Q(0))}
        for _ in range(7):
            z={compose(c,w) for w in z for c in (A,compose(h,A))}
        assert len(z)==128 and len({w[1] for w in z})==128
        rows+=1
print("direct noncommuting word tests:",rows)
