"""Small exact tests for adaptive-digits.md, Python 3.10+, standard library."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import prod


def entropy_power(values):
    """exp(N H) for an empirical law with N observations."""
    counts = Counter(values)
    n = sum(counts.values())
    return F(n**n, prod(m**m for m in counts.values()))


def refinements(A, T):
    """Use integer scalars and H=m Z at the finite places of T."""
    n = len(A)
    differences = [x-y for x in A for y in A]
    sums = [x+T*y for x in A for y in A]
    K = F(len(set(sums)), n)
    assert len(set(A)) == n
    m = 1
    trace = []
    distance_cost = F(1)
    while len({x % m for x in A}) < n:
        classes = defaultdict(list)
        for x in A:
            classes[x % m].append(x // m)
        Hx = entropy_power(x % m for x in A)
        Hdiff = entropy_power(x % m for x in differences)
        assert Hdiff / Hx**n <= entropy_power(differences) / n**(n*n)

        def test(d):
            # Return exp(n^2 h_D), exp(n^2 delta_D) for the quotient of size d.
            h = prod(entropy_power(x % d for x in C)**n for C in classes.values())
            h2 = entropy_power(x % (m*d) for x in A)**n / Hx**n
            assert h == h2
            cost = prod(entropy_power((x-y) % d for x in C for y in D)
                        for C in classes.values() for D in classes.values())
            assert h <= cost <= entropy_power(x % (m*d) for x in differences)/Hdiff
            return h, cost / h

        h, delta = test(T)
        # Equation (6), including the entropy before its cardinality bound.
        assert h <= entropy_power(sums)/n**(n*n) <= K**(n*n)
        d = T
        if delta == 1:
            # Uniform on cosets of a proper subgroup. Reveal only the cosets.
            assert h < T**(n*n)
            d = max(j for j in range(2, T) if T % j == 0 and test(j)[0] == 1)
            h, delta = test(d)
            assert h == delta == 1
        distance_cost *= delta
        trace.append((m, d, len(classes)))
        m *= d
    assert distance_cost <= entropy_power(differences) / n**(n*n)
    assert any(d != T for _, d, _ in trace)
    assert any(d == T for _, d, _ in trace)
    print(f"finite digits: T={T}, |A|={n}, (modulus, exposed index, cosets)={trace}")


def multiply(A, B):
    out = [0]*(len(A)+len(B)-1)
    for i, a in enumerate(A):
        for j, b in enumerate(B):
            out[i+j] += a*b
    return out


def mod_poly(A, f):
    r = list(A)
    while len(r) >= len(f):
        lead = r[-1]
        for j, c in enumerate(reversed(f)):
            r[-j-1] -= lead*c
        assert r.pop() == 0
    return r


def irreducible5(P):
    # A reducible quintic has a factor of degree one or two.
    for d in (1, 2):
        for smaller in product(range(2), repeat=d):
            if not any(a % 2 for a in mod_poly(P, smaller+(1,))):
                return False
    return True


def krylov_mod_prime(Q, f, prime):
    """Rank of 1,Q,...,Q^(d-1) modulo (prime,f), a rational rank lower bound."""
    d = len(f)-1
    row = [1]
    basis = {}
    for _ in range(d):
        v = row+[0]*(d-len(row))
        for j in range(d):
            if v[j] == 0:
                continue
            if j not in basis:
                inv = pow(v[j], -1, prime)
                basis[j] = [(a*inv) % prime for a in v]
                break
            v = [(a-v[j]*b) % prime for a, b in zip(v, basis[j])]
        row = [a % prime for a in mod_poly(multiply(row, Q), f)]
    return len(basis)


def polynomial_choices():
    reductions = [q+(1,) for q in product(range(2), repeat=5)
                  if irreducible5(q+(1,))]
    assert len(reductions) == 6
    P = (1, 0, 1, 0, 0, 1)
    assert P in reductions
    # f=P^6-2 is irreducible: a monic integral factorization would reduce
    # to two positive powers of P mod 2. Their product mod P would be
    # divisible by 4, whereas f mod P is -2.
    f = [1]
    for _ in range(6):
        f = multiply(P, f)
    f[0] -= 2
    assert len(f) == 31
    assert krylov_mod_prime(P, f, 1009) == 6
    checked = 0
    for Q in reductions:
        if Q == P:
            continue
        for extra in product(range(2), repeat=5):
            lift = tuple(x+2*y for x, y in zip(Q, extra))+(1,)
            assert any(krylov_mod_prime(lift, f, p) == 30
                       for p in (1009, 1013, 1019, 1021))
            checked += 1
    print(f"degree 30: {len(reductions)} quintic reductions, distinguished lift "
          f"has degree 6, {checked} other-reduction lifts all have degree 30")


if __name__ == "__main__":
    refinements([4*x for x in range(18)], 12)
    refinements([3*x+270*y for x in range(10) for y in range(2)], 15)
    polynomial_choices()
