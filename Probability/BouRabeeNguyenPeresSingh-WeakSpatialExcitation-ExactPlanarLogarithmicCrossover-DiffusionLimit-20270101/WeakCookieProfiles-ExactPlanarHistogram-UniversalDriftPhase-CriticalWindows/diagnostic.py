from itertools import product
from collections import Counter
from fractions import Fraction as Q
import math
moves=((1,0),(-1,0),(0,1),(0,-1))
profiles=[(Q(1),)+(Q(0),)*7,(Q(1),)*3+(Q(0),)*5,
          tuple(Q(1,k) for k in range(1,9))]
checked=0
for steps in product(moves,repeat=7):
    x=y=0; positions=[(x,y)]
    for dx,dy in steps:
        x+=dx; y+=dy; positions.append((x,y))
    counts=Counter(); departures=Counter()
    spatial_marks=Counter()
    for pos in positions:
        counts[pos]+=1
        m=counts[pos]
        departures[m]+=1
        spatial_marks[(pos,m)]+=1
    for j in range(1,9):
        assert departures[j]==sum(v>=j for v in counts.values())
        for pos,v in counts.items():
            assert spatial_marks[pos,j]==int(j<=v)
    for w in profiles:
        actual=sum(w[j-1]*c for j,c in departures.items())
        via=sum(sum(w[:v]) for v in counts.values())
        assert actual==via
    checked+=1
print("PASS exact deterministic tail and spatial mark inversion and three cookie-sum profiles")
print("paths",checked,"departures per path",8)
print("sharp coefficient endpoints",1-math.exp(-math.pi), math.pi)
for theta in [0,.25,.5,.75,1]:
    print("mixture theta",theta,"coefficient",(1-theta)*math.pi+theta*(1-math.exp(-math.pi)))
for gamma in [0,.25,.5,.75,.99]:
    print("power gamma",gamma,"coefficient",math.pi**gamma*math.gamma(1-gamma))
for c in [-2,-1,0,1,2]:
    phi=-math.expm1(-c)/c if c else 1
    print("critical c",c,"coefficient",math.pi*phi)
print("Numerical coefficients illustrative; exact finite identities only, not statistical validation.")
