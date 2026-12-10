#!/usr/bin/env python3
from itertools import combinations
from math import isqrt

R = 25
D = R*R
circle = [(isqrt(D-y*y),y) for y in range(-R+1,R)
          if isqrt(D-y*y)**2+y*y == D]
def d2(a,b):
    return (a[0]-b[0])**2+(a[1]-b[1])**2

triples = checks = 0
for a,b,c in combinations(circle,3):
    triples += 1
    for x in range(-R,2*R+1):
        for y in range(-2*R,2*R+1):
            if (x,y)==(0,0):
                continue
            p=(x,y)
            bound=max(d2(p,a),d2(p,c))
            if bound<=D:
                assert d2(p,b)<bound
                checks += 1
print(f"Exact integer diagnostic: {triples} ordered circle triples and {checks} lens comparisons.")
