from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import gcd, isqrt

def c(n):
    z = 12*n-3
    k = isqrt(z)
    return 3*n-k-(k*k != z)

for v in (7,10,11,12,13):
    d = [c(i)+c(v-i) for i in range(1,v//2+1)]
    a = [c(i)+c(v+1-i) for i in range(2,(v+1)//2+1)]
    assert (max(d),max(a)) == {7:(9,10),10:(16,17),11:(19,20),12:(21,22),13:(24,25)}[v]
    print(v,"disconnected",*d,"articulation",*a)
assert [i for i in range(2,8) if c(i)+c(14-i)>=24] == [2,3,4,7]
assert [i for i in range(1,7) if c(i)+c(13-i)>=24] == [1]
lo = F(314,100)*F(173,100)
assert F(173,100)**2 < 3
for cap,kind in [(8,4),(6,2),(5,0)]:
    assert all((l+kind)*lo > l*l for l in range(3,cap+1))
for l,t in [(9,15),(7,11),(8,12)]:
    assert t*lo > l*l
assert F(11,10)+F(11,2)*F(114,1000)<F(173,100)
assert F(53,10)**2>28
assert F(11,10)+F(53,10)*F(114,1000)<F(173,100)
# Verify w(1.1) < .114 by its increasing defining polynomial,
# using the lower bound 1.73 on sqrt(3).
assert F(114,1000)**2+F(173,100)*F(114,1000)>F(21,100)
print("All strict area and numerical margins verified")

dirs = [(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
seen={}
for steps in combinations_with_replacement(range(6),6):
    x=sum(dirs[i][0] for i in steps)
    y=sum(dirs[i][1] for i in steps)
    q=x*x+x*y+y*y
    if q>28:
        assert q in (31,36)
        assert (x,y) not in seen
        seen[x,y]=steps
assert len(seen)==18
h=[(0,0),(1,0),(2,1),(2,2),(1,3),(0,3),(-1,2),(-1,1)]
p=list(zip(h,h[1:]+h[:1]))
area2=sum(x*v-y*u for (x,y),(u,v) in p)
bdry=sum(gcd(abs(x-u),abs(y-v)) for (x,y),(u,v) in p)
assert (area2,bdry)==(14,8)
assert (area2+bdry)//2+1==12
print("18 unique long six-step displacements; axial hull has 12 lattice sites")
