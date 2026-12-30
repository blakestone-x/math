"""Exact rational bounds for the square's Hilbert unit-ball area."""
from fractions import Fraction as F
from math import factorial

t = F(19,25)
z = {(2,0): F(3,2), (3,0): F(-1,2),
     (0,2): F(3,2), (1,2): F(-3,2)}
p = {(0,0): F(1)}
lower = F(0)
for _ in range(8):
    lower += 2 * sum(c*t**(i+j+2)/((j+1)*(i+j+2))
                     for (i,j),c in p.items())
    new = {}
    for (i,j),c in p.items():
        for (a,b),d in z.items():
            key=(i+a,j+b)
            new[key]=new.get(key,F(0))+c*d
    p=new
assert lower == F(8508773029999201900606994889674057406607,
                  7786800892972678411751985549926757812500)
assert lower > F(109,100)
e2_lower = sum(F(2**k,factorial(k)) for k in range(7))
assert e2_lower == F(331,45) > F(22,3)
cosh_upper = 1+F(1,2)+F(1,24)+F(1,720)*F(56,55)
assert 2*(cosh_upper-1) == F(10753,9900) < F(109,100)
print("Square area/pi >", lower)
print("Hyperbolic area/pi <", 2*(cosh_upper-1))
