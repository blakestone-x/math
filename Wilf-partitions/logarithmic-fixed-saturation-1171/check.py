"""Exact finite tests; no floating-point asymptotic extrapolation."""
from functools import lru_cache
from fractions import Fraction as F
from itertools import combinations, product
from math import prod, factorial


def baseline(k, f):
    return (k*(k+1)*(k+2)+f*(f*f-1))//6


# Work at exp(t)=2 with abstract pair activity 1/3, finite labels.
def factor(N, m):
    labels = tuple(range(1, N+1))
    fixed = {i: F(2)**(m*m-i*i) for i in labels}

    def edge(i, j):
        return F(2)**(m*m-2*i*j)/3

    def norm(i, j):
        return edge(i, j)/((1+fixed[i])*(1+fixed[j]))

    @lru_cache(None)
    def count(ids, normalized):
        if not ids:
            return F(1)
        i, *rest = ids
        total = (1 if normalized else 1+fixed[i])*count(tuple(rest), normalized)
        for j in rest:
            val = norm(i, j) if normalized else edge(i, j)
            total += val*count(tuple(k for k in rest if k != j), normalized)
        return total

    matching = count(labels, True)
    assert count(labels, False) == matching*prod(1+fixed[i] for i in labels)
    bound = F(1)
    for i in labels:
        row = F(0)
        for j in range(i+1, N+1):
            if 2*i <= m < j:
                row += norm(i, j)
            else:
                bound *= 1+norm(i, j)
        bound *= 1+row
    assert matching <= bound
    for i, j in combinations(labels, 2):
        if j <= m and ((2*i <= m) == (2*j <= m)):
            assert (3*norm(i, j))**4 <= F(2)**(-3*m*m)
        elif j <= m:
            assert 3*norm(i, j) <= F(2)**(-m*(i+m-j))
        elif i <= m and 2*i > m:
            assert (3*norm(i, j))**4 <= F(2)**(-3*m*m-4*m*(j-m))
        elif i > m:
            assert 3*norm(i, j) <= F(2)**(-m*m-2*m*(i+j-2*m))
        else:
            assert 3*norm(i, j) <= F(2)**(i*i-2*i*j)


n_factor = 0
for N in range(2, 11):
    for m in range(1, N+1):
        factor(N, m)
        n_factor += 1


def swap(pi):
    def switch(i):
        return 5-i if i in (2, 3) else i
    return {switch(i): switch(j) for i, j in pi.items()}


def weight(pi):
    return sum(i*j for i, j in pi.items())


n_check = n_swap = 0
for m in (15, 16):
    r, b = 4, 3
    f, k = m-r, m+r
    W = sum(i*i for i in range(1, m+1))
    assert W+r*(r+1)*(2*m+1)//2 == baseline(k, f)
    for parity in (0, 1):
        n = W + 12000 + parity
        seen = set()
        for I in combinations(range(4, 8), 2):
            S = 22
            vecs = [xs for xs in product(range(6), repeat=2)
                    if sum(i*x for i, x in zip(I, xs)) <= S]
            assert len(vecs)*factorial(len(I))*prod(I) >= S**len(I)
            for u in range(b+1):
                sets = list(combinations(range(1, b+1), u))
                for holes, news, xs in product(sets, sets, vecs):
                    fixed = set(range(3, m+1))-set(I)-{m+1-j for j in holes}
                    fixed |= {m+j for j in news}
                    pi = {i: i for i in fixed}
                    pi[2], pi[m+b+1] = m+b+1, 2
                    unused = list(range(1, S+r))
                    for i, x in zip(I, xs):
                        y = unused.pop(x)
                        assert x < y <= x+r
                        v = m+b+1+y
                        pi[i], pi[v] = v, i
                    if (n-sum(fixed)) % 2:
                        pi = swap(pi)
                        n_swap += 1
                    assert (n-weight(pi)) % 2 == 0
                    v = (n-weight(pi))//2
                    assert v > max(pi)
                    pi[1], pi[v] = v, 1
                    assert weight(pi) == n and len(pi) == k
                    assert sum(i == j for i, j in pi.items()) == f
                    assert all(pi[j] == i for i, j in pi.items())
                    code = tuple(sorted(pi.items()))
                    assert code not in seen
                    seen.add(code)
                    if pi[2] == 2:
                        pi = swap(pi)
                    assert pi[2] == m+b+1 and pi[3] == 3
                    assert {i for i, j in pi.items() if i == j} == fixed
                    n_check += 1

print("PASS: exact finite weighted factorizations and matching bounds:", n_factor)
print("PASS: boundary and simplex constructions:", n_check, "parity swaps:", n_swap)
