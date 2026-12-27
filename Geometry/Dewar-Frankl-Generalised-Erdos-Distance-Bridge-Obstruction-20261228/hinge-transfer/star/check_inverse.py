"""Small exact tests of the inverse proof. Python 3.10+, standard library."""
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd

# Gaussian scaling on two independent coordinate slots, the second
# recording a projection modulo the first. No floating-point arithmetic.
def mul(a, b):
    x, y = a
    u, v = b
    return (x*u-y*v, x*v+y*u)


def div(a, b):
    x, y = b
    z = x*x + y*y
    return tuple(F(t, z) for t in mul(a, (x, -y)))


def sub(a, b):
    return tuple(x-y for x, y in zip(a, b))


def lift():
    # Model linear projection in §3. Include the zero-projection case.
    vals = tuple(product(range(-2, 3), repeat=2))
    n = 0
    for u in vals:
        if u in ((0, 0), (1, 0)):
            continue
        for t in product(vals, repeat=2):
            w = tuple(mul(u, c) for c in t)
            diff = tuple(sub(a, b) for a, b in zip(w, t))
            back = tuple(div(c, sub(u, (1, 0))) for c in diff)
            assert back == t
            assert (diff[1] == (0, 0)) == (t[1] == (0, 0))
            n += 1
    print('Lift and projection cases:', n)


def places():
    # The order of 1-u agrees with that of a unit outside primes
    # dividing the difference numerator. Test inherited high orders.
    n = 0
    for a, b, p in product(range(-20, 21), range(1, 21), [43, 47, 53, 59]):
        if a == 0 or a == b or gcd(a, b) != 1:
            continue
        for k in range(3):
            v = b*p**k
            w = a*p**k
            for t in (v, w, v-w):
                assert t % p**k == 0 and t % p**(k+1)
            n += 1
    print('Order inheritance cases:', n)


def bounds():
    cnt = 0
    for cp, a in product([1, 100, 10**6], [F(1,10**6), F(1,10**100)]):
        sig = F(1, 101*(cp+4))
        assert F('.5')-sig*(cp+F('.6')) > F('.48')
        assert sig*F('.02')*F('.02') > sig*F('1e-14')
        assert sig*F('.02')*F('.2') < sig*F('.1')
        assert sig*F('.25') < sig*F('.6')
        assert a*F('.4') > 0
        for eps in (F('.001'), F('.1'), F('.5')):
            xi = min(eps/21, F('.009'))
            assert max(F(4,3)+5*xi/3, F('1.5')-eps+xi,
                       F('1.5')-eps/2+3*xi/2, (3-5*eps+xi)/2) < F('1.5')
            cnt += 1
    print('Inverse and radial parameter cases:', cnt)


if __name__ == '__main__':
    lift()
    places()
    bounds()
    print('Finite tests only. No certification of the number-field or asymptotic inputs.')
