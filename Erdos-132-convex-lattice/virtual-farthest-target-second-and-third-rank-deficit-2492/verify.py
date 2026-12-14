"""Independent integer-coefficient and offset checks, Python 3 standard library."""
from itertools import combinations_with_replacement
from math import prod

class Poly(tuple):
    # Low coefficient first, remove high zero entries.
    def __new__(cls, xs):
        if isinstance(xs, int):
            xs = (xs,)
        v = list(xs)
        while v and v[-1] == 0:
            v.pop()
        return tuple.__new__(cls, v)
    def __add__(self, other):
        from itertools import zip_longest
        return Poly(a+b for a,b in zip_longest(self, Poly(other), fillvalue=0))
    __radd__ = __add__
    def __neg__(self):
        return Poly(-a for a in self)
    def __sub__(self, other):
        return self + -Poly(other)
    def __rsub__(self, other):
        return Poly(other) + -self
    def __mul__(self, other):
        t = Poly(other)
        v = [0]*(len(self)+len(t))
        for i,a in enumerate(self):
            for j,b in enumerate(t):
                v[i+j] += a*b
        return Poly(v)
    __rmul__ = __mul__
    def __pow__(self, n):
        return prod([self]*n, start=Poly(1))

z = Poly((0,1))
T,U = [1,z],[1,2*z]
for p in (T,U):
    while len(p)<8:
        p.append(2*z*p[-1]-p[-2])
A = 4*z**2-3
assert (U[1]+U[3])*A == U[5]
assert z*A == T[3]
lhs = 4*(1-z**2)*U[5]*A**2-(1-A)**2-(1-A)*A*(2+2*T[7])
rhs = 8*(1-z**2)*(2*z**2-1)*(2*T[3]-1)
assert lhs == rhs
print('residual numerator, low coefficients first:', tuple(lhs))
for h in (1,2):
    words = list(combinations_with_replacement(range(1,h+1),3))
    rem = [w for w in words if w[0]!=w[1]]
    assert rem == ([] if h==1 else [(1,2,2)])
    print('maximum shift', h, 'all:',words,'residual:',rem)
