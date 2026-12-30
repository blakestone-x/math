#!/usr/bin/env python3
"""Exact integer checks of the four source systems and the w=172 identity."""
from itertools import combinations
from math import prod

systems = [
    ("Ramanujan (1)", (3,4,5,6), (-5,6,-3,4), (5,-4,-5,-4)),
    ("Vorobtsov (3)",(-34,-14,40,28),(14,34,28,40),(34,-34,-40,-40)),
    ("Vorobtsov (4)",(-21,-19,28,18),(19,21,18,28),(23,-23,-4,-4)),
    ("Vorobtsov (5)",(-90,-54,108,72),(54,90,72,108),(90,-90,-72,-72)),
    ("w=172 positive",(1,135,138,172),(-135,-1,172,138),(155,-155,-268,-268)),
    ("w=172 signed",(-46,-194,232,172),(194,46,172,232),(-202,202,-296,-296)),
]

def conv(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            out[i+j]+=x*y
    return out

def det(a,b,c):
    return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])

for label,A,B,N in systems:
    assert sorted(map(abs,A))==sorted(map(abs,B))
    polys=[conv(conv([a,n,b],[a,n,b]),[a,n,b]) for a,n,b in zip(A,N,B)]
    coeff=[sum(p[j] for p in polys[:3])-polys[3][j] for j in range(7)]
    assert coeff==[0]*7
    minors=[det(*[[A[i],N[i],B[i]] for i in ids]) for ids in combinations(range(4),3)]
    assert any(minors)
    print(f"{label}: cubic coefficients={coeff}; minors={minors}; max|N|={max(map(abs,N))}")
cubes={i**3:i for i in range(1,172)}
triples=[]
for x in range(1,172):
    for y in range(x,172):
        z=cubes.get(172**3-x**3-y**3,0)
        if y<=z: triples.append((x,y,z))
assert triples==[(1,135,138)]
print("Positive bases at w=172:",triples)
for d in [-27,27]:
    counts=[1+sum((y*y-x*x*x-d)%p==0 for x in range(p) for y in range(p)) for p in [5,7]]
    assert counts==([6,12] if d==-27 else [6,4])
    print(f"E({d:+}): #F5,#F7 = {counts}")
print("PASS")
