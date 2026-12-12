"""Check two-dimensional examples directly. No packages or input files."""
from itertools import product
from math import gcd


def verify(h, packing):
    # Start at a scaled triangular lattice. Explore a small rounding window.
    scale = (h+1) if packing else (2*h)//3
    best = None
    points = [(i,j) for i in range(h+1) for j in range(h+1-i)]
    for a,b,c,d in product(range(-2,3), repeat=4):
        a += scale
        b -= scale//2
        c -= scale//2
        d += scale
        n = a*d-b*c
        if n < 2:
            continue
        if (n < len(points) if packing else n > len(points)):
            continue
        if best and (n >= best[0] if packing else n <= best[0]):
            continue
        # Look for an explicit map Z^2 -> Z/n defined by one adjugate row.
        for x,y in [(d,-b),(-c,a)]:
            if any(gcd(t,n) != 1 for t in (x,y,x-y)):
                continue
            if (a*x+c*y)%n or (b*x+d*y)%n:
                raise ArithmeticError("kernel")
            s = {(i*x+j*y)%n for i,j in points}
            if len(s) == (len(points) if packing else n):
                best = (n, (0,x%n,y%n), (a,b,c,d))
    if best is None:
        raise ArithmeticError((h,packing))
    n, A, matrix = best
    print("Sidon" if packing else "Basis", "h =", h, "modulus", n,
          "set", A, "matrix by rows", matrix)


if __name__ == "__main__":
    for order in (9,18,45,60,100):
        for kind in (True,False):
            verify(order,kind)
