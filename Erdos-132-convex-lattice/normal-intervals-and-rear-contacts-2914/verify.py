"""Discrete controls for normal arcs, rear sharing, balances and angle bounds."""
from fractions import Fraction as F
from itertools import product
from math import factorial
assert __debug__

# Linearizations of the two cyclic membership words, including reversals.
splits = 0
for w in ("AAABBB", "AAHBB"):
    for z in (w,w[::-1]):
        for i in range(len(z)):
            word = z[i:]+z[:i]
            a = [j for j,t in enumerate(word) if t in "AH"]
            b = [j for j,t in enumerate(word) if t in "BH"]
            assert len(a)==len(b)==3
            if max(min(a),min(b)) < min(max(a),max(b)):
                assert any(min(g)==0 and max(g)==len(z)-1 for g in (a,b))
            splits += 1
print("cyclic block cuts including both orientations:",splits)

# Hexagon angles in multiples of 60 degrees.
def half(S):
    # Strict containment in a semicircle: at most two gap steps.
    return any(max((b-a)%6 for b in S)<=2 for a in S)
def lists(a):
    return [{(a+b)%6 for b in t} for t in ((-1,1),(-1,0,1),(0,1),(0,-1))]
cases = []
for j in (2,3):
    for x,y in product(lists(0),lists(j)):
        if half(x|y):
            cases.append((j,x,y))
assert cases == [(2,{0,1},{1,2})]
assert all(not half({0,1,2,b}) for b in (-1,3,4))
print("shared-rear lists: 32 tested, sole admissible type is adjacent/adjacent at 120")

def fits(t):
    return any(max(-90,t+s-30)<min(150,t+s+30) for s in (-360,0,360))
assert [d for d in (120,180,240) if fits(d)]==[120]
# The two zero rears would require opposite normals' ray directions.
assert (120-(-60))%360==180
types = {(d,k):7-d-2*k+int(k==3) for k in range(4) for d in range(7-k)}
assert {k:v for k,v in types.items() if v<0}=={(4,2):-1,(3,3):-1}
assert all(w>=1 or ((d,k)==(5,1) and w==0)
           for (d,k),w in types.items() if k<=1)
print("open rear cells and all",len(types),"pin types: exact")

def lower(x):
    return sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(4))
D,t,p = F('1.143'),F('.3555'),F('.5055')
assert lower(t)>(D+1)/(2*D) and lower(p)>1/D
assert 6*t+2*p>F(22,7)
assert 5*D-4==F('1.715') and (5*D-4)**2<3
print("four-disjoint scale and 4m normal comparison: exact")
