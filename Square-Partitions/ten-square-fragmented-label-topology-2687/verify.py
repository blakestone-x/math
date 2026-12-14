#!/usr/bin/env python3
"""Exact arithmetic and a finite diagnostic for the analytic 2687 proof."""
from fractions import Fraction as F
from math import comb

def atan_sum(x, n):
    return sum(((-1)**j*x**(2*j+1)/F(2*j+1) for j in range(n)), F(0))

pi_lower = 16*atan_sum(F(1,5), 8) - 4*atan_sum(F(1,239), 7)
assert pi_lower > F("3.14159")
t = F(3,5)
asin_lower = sum((F(comb(2*j,j), 4**j*(2*j+1))*t**(2*j+1)
                  for j in range(5)), F(0))
assert asin_lower > F("0.6433")
assert F(2,5)*(pi_lower/2 + asin_lower + t*F(4,5)) > F("1.038")**2
assert F(2,5)*(pi_lower/4 + asin_lower + t*F(4,5) + t*t) > F("0.9525")**2
assert pi_lower/5 > F(".79")**2 and pi_lower/10 > F(".56")**2
floor = {s: s*F(".56") for s in range(1,5)}
for s in range(5,8):
    floor[s] = (s-4)*F(".79") + 4*F(".56")
for s in range(8,10):
    floor[s] = (s-4)*F("1.038") + 4*F(".9525") - 4*t
z = list(map(F, ".56 .56 .56 .56 .79 .79 .79 .95 1.04 1.86".split()))
assert z == sorted(z) and sum(z) == F("8.46")
assert all(sum(z[:s]) <= floor[s] for s in floor)
sq = sum(x*x for x in z)
assert sq == F("8.5704")
assert (10*sq)**2 < 3*52**2
N, c = 12, 10
W = N+2*c
m = (N+W+2)//2
e = N+m-1
assert (N,c,W,m,e)==(12,10,32,23,34)
print("exact arithmetic: prefix floors, square sum 8.5704, N/c/W/m/e = 12/10/32/23/34")

def cross(bits, h, w, side, color, diagonal):
    start = ((x,0) for x in range(w)) if side=="T" else ((0,y) for y in range(h))
    adj = [(dx,dy) for dx in range(-1,2) for dy in range(-1,2)
           if (dx or dy) and (diagonal or not dx or not dy)]
    todo = [(x,y) for x,y in start if ((bits>>(w*y+x))&1)==color]
    seen = set(todo)
    while todo:
        x,y=todo.pop()
        if (side=="T" and y==h-1) or (side=="L" and x==w-1):
            return True
        for dx,dy in adj:
            u,v=x+dx,y+dy
            if (0<=u<w and 0<=v<h and (u,v) not in seen
                    and ((bits>>(w*v+u))&1)==color):
                seen.add((u,v))
                todo.append((u,v))
    return False

count = 0
for h in range(1,5):
    for w in range(1,5):
        for bits in range(1<<(h*w)):
            assert cross(bits,h,w,"L",0,False) != cross(bits,h,w,"T",1,True)
            count += 1
print(f"finite grid diagnostic: {count} colorings, clear 4-neighbor LR xor blocked 8-neighbor TB")
