from fractions import Fraction as F
from itertools import product
from math import isqrt

def c(n):
    a = 12*n - 3
    s = isqrt(a)
    return 3*n - s - (s*s < a)

caps = [c(i) for i in range(1, 13)]
assert caps == [0,1,3,5,7,9,12,14,16,19,21,24]
parts = [c(k)+c(12-k) for k in range(1, 7)]
cuts = [c(k)+c(13-k) for k in range(2, 7)]
assert parts == [21,20,19,19,19,18]
assert cuts == [22,22,21,21,21]
assert F(314,100)*F(173,100) > max(F(k*k,k+4) for k in range(3,9))
assert F(173,100)**2 < 3
widths = [(a,b,t) for a in range(10) for b in range(a,10)
          for t in range(b,10) if a+b+t<=9 and (a+1)*(b+1)>=12]
assert widths == [(2,3,3),(2,3,4),(3,3,3)]
assert 2+3 > 4
xy = tuple(product(range(4),repeat=2))
windows = {k:[(x,y) for x,y in xy if k<=x+y<=k+3] for k in range(-3,8)}
assert [k for k,p in windows.items() if len(p)>=12] == [1,2]
assert all(len(windows[k])==12 for k in (1,2))
print("Harborth caps:", *caps)
print("Disconnected caps:", *parts)
print("Cut-vertex caps:", *cuts)
print("Area and axial-width arithmetic: verified")
print("Centered four-diagonal windows: 1 and 2, twelve points each")
