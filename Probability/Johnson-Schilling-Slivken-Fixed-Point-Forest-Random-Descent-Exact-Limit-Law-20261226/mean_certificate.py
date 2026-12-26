from fractions import Fraction
from math import factorial
N = 32
a = [Fraction(1)] * (N+3)   # index p, ignore p=0
total = Fraction(0)
for d in range(N+1):
    total += a[1] / factorial(d+1)
    a = [a[p+1] - Fraction(p,p+1)*a[p]
         for p in range(len(a)-1)]
error = Fraction(2**33, factorial(34)) / (1-Fraction(2,35))
assert Fraction(1263318952404276,10**15) < total-error
assert total+error < Fraction(1263318952404277,10**15)
print("PASS: exact rational mean interval and tail bound")
