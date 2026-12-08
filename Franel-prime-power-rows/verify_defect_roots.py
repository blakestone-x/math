"""Bounded independent checks for the corrected a=1 Franel defect roots."""
from fractions import Fraction
from functools import lru_cache
from math import comb

BOUND = 78125


def exact_signed_reciprocal(N, j):
    assert 1 <= N <= 53 and N % 2 == 1 and 0 <= j < N
    return sum(
        (Fraction((-1)**k, comb(N - 1, k)) for k in range(j, N)),
        Fraction(0),
    )


def check_reciprocal():
    checks = 0
    for N in range(1, 54, 2):
        for j in range(N):
            observed = exact_signed_reciprocal(N, j)
            target = Fraction(N, N + 1) * (1 + Fraction((-1)**j, comb(N,j)))
            assert observed == target
            checks += 1
    return checks


def prime(n):
    return n >= 2 and all(n % d for d in range(2, int(n**0.5) + 1))


def check_middle_sums():
    checks = 0
    for N in range(5, 152, 2):
        n = N-1
        ell = next(ell for ell in range(n//2+1,n) if prime(ell))
        L, U = N-ell, ell-1
        assert all((comb(n,k) % ell == 0) == (L <= k <= U) for k in range(N))
        signed = sum((-1)**k*comb(n,k) for k in range(L,U+1))
        inverse = sum((Fraction((-1)**k, comb(n,k)) for k in range(L,U+1)), Fraction(0))
        assert signed == 2*(-1)**U*comb(n-1,U) != 0
        assert inverse == Fraction(2*N*(-1)**L, (N+1)*comb(N,L)) != 0
        checks += 3
    return checks


@lru_cache(None)
def row_units(p,q,digits):
    """Exact modular product, clearing p only from each successive ratio."""
    N = p**q
    assert N <= BOUND
    M = p**digits
    u = 1
    out = [u]
    for k in range(1,N):
        den, num = k, N
        while den % p == 0:
            den //= p
            num //= p
        u = u*(1-num*pow(den,-1,M))%M
        assert u % p == 1
        out.append(u)
    return out


def corrected(p,q,r,h):
    """D at precision h, computed from the full signed row."""
    N = p**q
    mod = p**(q+h)
    acc = sum(pow(u,r,mod) for u in row_units(p,q,q+h)) % mod
    assert acc % N == 0
    return (1-r*N)*(acc//N)%p**h


def defect(p,q,r,h):
    """Normalized increment E at precision h."""
    m = 3*q
    d = (corrected(p,q,r,m+h)-corrected(p,q-1,r,m+h))%p**(m+h)
    assert d % p**m == 0
    return d//p**m


def v(n,p):
    assert n != 0
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def product(r):
    return r*(r-1)*(r+1)


def divided_defect(p,q,r,h=1):
    P = product(r)
    e = v(P,p)
    y = defect(p,q,r,h+e)
    assert y%p**e == 0
    mod = p**h
    return (y//p**e)*pow(P//p**e,-1,mod)%mod


def check_reductions():
    count = 0
    for p,qs in [(5,(1,2,3,4)),(7,(1,2,3)),(11,(1,2)),(13,(1,2))]:
        H = sum(pow(i,-2,p*p) for i in range(1,p))% (p*p)
        assert H%p == 0
        eta = H//p
        for q in qs:
            for r in range(p,p+p):
                pred = -eta*(2-3*r)*pow(24,-1,p)
                if p == 5 and q == 1:
                    pred += r*r+1
                assert divided_defect(p,q,r) == pred%p
                count += 1
    return count


def check_five_collision():
    # r=-1+25: Taylor divided difference determines E'(-1) modulo 25,
    # because E(-1)=0 and the square error vanishes after division by 25.
    for q in range(2,8):
        E = defect(5,q,24,4)
        assert E%25 == 0 and (E//25)%25 == 15
        # Independently test the non-fixed root residue and both factors.
        assert divided_defect(5,q,9,2) == 0
        assert divided_defect(5,q,4,2) == 10
        print(f"p=5, q={q}: E'(-1) ≡ 15 and rho ≡ 9 (mod 25)")
    return 18



def character(u,p):
    z = pow(u,(p-1)//2,p)
    assert z in (1,p-1)
    return 1 if z == 1 else -1


def check_quadratic_characters():
    cases = 0
    for p in (5,13,17,29,37,113):
        for a in range(4,p,4):
            if sum(character(comb(a-1,k),p) for k in range(a)) != 0:
                continue
            N = a*p
            assert N <= BOUND
            ell = next(ell for ell in range(N//2+1,N) if prime(ell))
            signs = [1]
            u = 1
            for k in range(1,N):
                g = p if k%p == 0 else 1
                u = u*(1-(N//g)*pow(k//g,-1,p))%p
                signs.append(character(u,p))
            assert sum(signs) == 0
            assert sum(signs[N-ell:ell]) != 0
            cases += 2
    return cases

def main():
    n = check_reciprocal()+check_middle_sums()+check_reductions()+check_five_collision()+check_quadratic_characters()
    print(f"{n} bounded exact rational/modular checks passed.")


if __name__ == "__main__":
    main()
