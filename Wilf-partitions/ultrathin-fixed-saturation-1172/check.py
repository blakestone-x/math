"""Finite exact checks. Use rational stand-ins 0<C<1 in the maximization."""
from fractions import Fraction as F
from itertools import combinations, permutations
from math import factorial


def weight(pi):
    return sum(i*j for i, j in pi.items())


cases = swaps = 0
for m in (13, 14):
    b = 4
    W = sum(i*i for i in range(1, m+1))
    for r in range(1, 5):
        f, k = m-r, m+r
        assert 6*W+3*r*(r+1)*(2*m+1) == k*(k+1)*(k+2)+f*(f*f-1)
        for parity in (0, 1):
            n = W+4000+parity
            seen = set()
            for a in range(b):
                sets = list(combinations(range(2, b+1), a))
                for holes in sets:
                    for news in sets:
                        fixed = set(range(r+1, m+1)) - {m+1-j for j in holes}
                        fixed |= {m+j for j in news}
                        assert len(fixed) == f and m in fixed and m+1 not in fixed
                        for highs in permutations(range(m+b+1, m+b+6), r-1):
                            pi = {i: i for i in fixed}
                            for i, j in enumerate(highs, 2):
                                pi[i], pi[j] = j, i
                            if (n-weight(pi)) % 2:
                                del pi[m]
                                pi[m+1] = m+1
                                swaps += 1
                            v = (n-weight(pi))//2
                            assert v > max(pi)
                            pi[1], pi[v] = v, 1
                            assert weight(pi) == n and len(pi) == k
                            assert sum(i == j for i, j in pi.items()) == f
                            assert all(pi[j] == i for i, j in pi.items())
                            code = tuple(sorted(pi.items()))
                            assert code not in seen
                            seen.add(code)
                            cases += 1
            assert len(seen) == 20*factorial(5)//factorial(6-r)

# For x=sqrt(lambda), complete the square exactly.
tests = 0
for sqrt_C in (F(1, 3), F(2, 3), F(9, 10)):
    for u in range(1, 41):
        sqrt_Z = F(u, 20)
        beta, root_L = min(sqrt_Z, 1), max(sqrt_Z, 1)
        root_star = min(root_L, sqrt_C/beta)
        assert sqrt_C <= root_star <= 1
        assert root_star**2/root_L**2 == min(1, (sqrt_C/sqrt_Z)**2)
        def objective(x):
            return 2*sqrt_C*x - beta*x*x
        for j in range(101):
            x = F(j, 100)*root_L
            assert objective(root_star)-objective(x) >= beta*(root_star-x)**2
            tests += 1

print('PASS: distinct exact outputs:', cases, 'boundary swaps:', swaps)
print('PASS: rational optimizer gap checks:', tests)
