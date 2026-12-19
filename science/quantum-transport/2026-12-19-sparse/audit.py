"""Adversarial diagnostics for all.md. No theorem relies on this script."""
from fractions import Fraction as F
from itertools import product
from random import Random


def powers():
    """All resource orders, including every floor/ceiling in the construction."""
    # epsilon = 2^-12; even exponents remove irrational roots
    q = 2**6
    count = 0
    for u, v, w in product(range(20, 111, 2), repeat=3):
        N, k, E = 2**u, 2**v, 2**w
        ps = min(N, k*k, 2**((v+w)//2), E)
        ds = min(k, N, 2**(w//2))
        assert ds <= ps <= min(ds*ds, k*ds)
        n = ps//(q*q)
        L = 1 << (min(n, k//q)-1).bit_length()
        g = (n+L-1)//L
        p = g*L
        d = min(p, ds//q)
        assert g <= L and n <= p <= 3*n
        assert p <= 12*d*d and p*q <= d*(q+6*k)
        assert d*d*q*q <= E and d*q <= k
        assert (p+g*g*L)*q*q <= 15*E
        assert p*d <= p**4
        count += 1
    print('Integer budget cases', count)


def bracketing():
    """Exact signed, crossed leaf moment solves with two interior transmission controls."""
    rand = Random(456789)
    cases = 0
    for r in range(1, 257):
        H = F(1, 2**r)
        for sgn, a, b in product((-1, 1), (-1, 0, 1), (-1, 0, 1)):
            t = F(rand.randrange(-100, 100), 17)
            X = [t+F(rand.randrange(1, 11))*H, t-F(rand.randrange(1, 11))*H]
            delta = sgn*H
            q = sgn*H**3
            J0 = (t*a+b*H-X[1]*a-2*q)/(X[0]-X[1])
            J = [J0, a-J0]
            W = [x*j+q for x,j in zip(X, J)]
            assert sum(J) == a and sum(W) == t*a+b*H
            for x,j,w in zip(X, J,W):
                assert delta*(w-x*j) == H**4
                h = H**3/100
                x1, x2 = x-F(3,2)*h, x+F(4,3)*h
                c1 = (x2*j-w)/(x2-x1)
                c2 = j-c1
                assert x1*c1+x2*c2 == w
                assert -sgn*c1>0 and sgn*c2>0
            cases += 1
    print('Signed leaf and interior-window solves', cases)


if __name__ == '__main__':
    powers()
    bracketing()
