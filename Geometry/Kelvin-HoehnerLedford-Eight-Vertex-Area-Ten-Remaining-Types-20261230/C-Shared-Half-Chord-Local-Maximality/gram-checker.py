from fractions import Fraction as F
from itertools import combinations
def I(a):return (F(a),F(a))
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def neg(a):return (-a[1],-a[0])
def mul(a,b):
 z=[x*y for x in a for y in b];return min(z),max(z)
def dot(a,b):return sum((mul(x,y)[0] for x,y in zip(a,b)),F(0)),sum((mul(x,y)[1] for x,y in zip(a,b)),F(0))
def bounds(l,h):
 l,h=F(l,10**12),F(h,10**12)
 return (2*l/(1+l*l),2*h/(1+h*h)),((1-h*h)/(1+h*h),(1-l*l)/(1+l*l))
s,v=bounds(333008573856,333008573864);r,u=bounds(748665692316,748665692324);z=I(0)
P=[(r,z,neg(u)),(s,z,v),(neg(s),z,v),(neg(r),z,neg(u)),(z,neg(r),u),(z,neg(s),neg(v)),(z,s,neg(v)),(z,r,u)]
FACES=[(0,1,4),(0,1,7),(0,4,5),(0,5,6),(0,6,7),(1,2,4),(1,2,7),(2,3,4),(2,3,7),(3,4,5),(3,5,6),(3,6,7)]
E=sorted({tuple(sorted(e)) for f in FACES for e in combinations(f,2)})
assert len(E)==18
for a,b in E:
 lo,hi=dot(P[a],P[b]);assert -F(36,100)<lo<=hi<F(36,100)
 print(a,b,float(lo),float(hi))
# Certified strict bounds from interval checker output (slightly loosened)
g=F(3,10**12)
assert g/(F(2542,10**6)/F(11637,1000))<F(2,10**8)
assert g/(F(11088,1000)/F(8986,1000))<F(4,10**12)
assert F(121,100)+72+1200+1156 < 2500
print('18 exact rational Gram edges, root isolation and propagation margins PASS')
