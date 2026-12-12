"""Bounded, exact diagnostics for the signed rational-zero proof."""
from fractions import Fraction
from functools import lru_cache
from math import comb


def row(N):
    ans = [1]
    for k in range(1, N):
        ans.append(ans[-1]*(N-k)//k)
    return ans


@lru_cache(None)
def T(N, r):
    bases = (((-1)**(k & 1))*b for k,b in enumerate(row(N)))
    if r >= 0:
        return sum(x**r for x in bases)
    return sum((Fraction(1,x**(-r)) for x in bases), Fraction(0))


def D(N, r):
    return (Fraction(1,N)-r)*T(N,r)


def moment_checks():
    nchecks = 0
    for r in (3,5,7,9,11):
        # A_l was obtained as a nonnegative continuous moment in the proof.
        # Here compute the alternating coefficient sum exactly.
        A = [sum((-1 if j%2 else 1)*comb(2*l,l+j)**r
                 for j in range(-l,l+1)) for l in range(21)]
        assert A[0] == 1 and A[1] == 2**r-2
        nchecks += 2
        for l in range(1,20):
            assert A[l] > A[l-1] > 0
            assert A[l]**2 <= A[l-1]*A[l+1]
            assert A[l] == (-1)**l*T(2*l+1,r)
            nchecks += 3

    # Independent Laurent expansion of the convolution integral for small l, r.
    # Coordinates track angular exponents in the first r-1 independent angles.
    def mul_factor(poly, x):
        out = {}
        for key, value in poly.items():
            for m, coeff in ((-1,1),(0,2),(1,1)):
                new = tuple(a+m*b for a,b in zip(key,x))
                sign = -1 if m and all(i==-1 for i in x) else 1
                out[new] = out.get(new,0)+value*coeff*sign
        return out

    for r in (3,5):
        zero = (0,)*(r-1)
        factors = [tuple(int(i==j) for i in range(r-1)) for j in range(r-1)]
        factors += [(-1,)*(r-1)]
        poly = {zero: 1}
        for l in range(1,5):
            for f in factors:
                poly = mul_factor(poly,f)
            assert poly[zero] == (-1)**l*T(2*l+1,r)
            nchecks += 1
    return nchecks


def endpoint_checks():
    checks = 0
    cases = [(p,q) for p in (5,7,11,13,17) for q in (1,2)] + [(5,3),(7,3)]
    for p,q in cases:
        N, M = p**q, p**(q-1)
        assert N <= 343
        for r, value in ((-1,2),(0,1),(1,0)):
            assert D(N,r) == D(M,r) == value
            checks += 2
        for r in range(2,12):
            assert abs(D(N,r)) > abs(D(M,r)) > 0
            checks += 1
        for m in range(2,10):
            for K in (k for k in (M,N) if k>=5):
                assert abs(T(K,-m)-2) <= Fraction(K-2,(K-1)**m)
                if m%2 == 0:
                    assert 2*m+Fraction(2,K) <= D(K,-m) < 2*m+Fraction(5,K)
                else:
                    assert 2*m+Fraction(1,K) < D(K,-m) < 2*m+Fraction(3,K)
                checks += 2
            if M == 1:
                assert D(M,-m) == m+1 < D(N,-m)
            else:
                assert D(N,-m) < D(M,-m)
            checks += 1
    return checks


def main():
    checks = moment_checks()+endpoint_checks()
    print(f"{checks} exact rational/integer checks (row length <= 343).")


if __name__ == "__main__":
    main()
