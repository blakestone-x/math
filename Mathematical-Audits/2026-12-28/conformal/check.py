"""Exact arithmetic checks for the conformal risk lower bound."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement as multisets
from math import comb


def binomial(n, p):
    a, b = p.numerator, p.denominator
    weights = [comb(n, k)*a**k*(b-a)**(n-k) for k in range(n+1)]
    assert sum(weights) == b**n
    return weights, b**n


def linear_risk(N, p, alpha):
    """Direct rule on N-1 samples for L(t)=X(1-t), X~Ber(p)."""
    d = N*alpha - 1
    if d < 0:
        return Q(0)
    weights, den = binomial(N-1, p)
    return p*sum(w*(1 if k <= d else d/k)
                 for k, w in enumerate(weights))/den


def envelope(N, p, alpha):
    weights, den = binomial(N, p)
    def clipped(c):
        return sum(w*min(Q(k, N), c) for k, w in enumerate(weights))/den
    return clipped(max(Q(0), alpha-Q(1,N))), clipped(alpha)


def regression():
    for N,p,a,lo,hi in [
        (100, Q(1,100), Q(1,10), Q(0), Q(1,100)),
        (400, Q(1,2), Q(49,100), Q(4841697669,10**10), Q(4841697670,10**10)),
        (400, Q(1,2), Q(1,2), Q(4899855125,10**10), Q(4899855126,10**10)),
    ]:
        risk = linear_risk(N,p,a)
        low, high = envelope(N,p,a)
        assert low <= risk <= high and lo < risk < hi < a-Q(2,N)
        print(f'N={N} p={p} alpha={a} risk={float(risk):.12f} < {a-Q(2,N)}')
    for N in range(2, 60, 2):
        low, high = envelope(N, Q(1,2), Q(1,2))
        assert Q(1,2)-high == Q(comb(N,N//2), 2**(N+2))
        assert low <= linear_risk(N, Q(1,2), Q(1,2)) <= high


def finite_paths():
    # Four parameter values, right-continuous step interpolation.
    alphabet = [tuple(reversed(row)) for row in multisets(range(3), 4)]
    B = 2
    count = tied = defaults = strict = 0
    for N in range(2, 6):
        for rows in multisets(alphabet, N):
            sums = [sum(col) for col in zip(*rows)]
            for twice_T in range(2*N*max(r[-1] for r in rows), 2*N*B):
                # twice_T = 2*N*alpha. Compare doubled totals as integers.
                twice_d = twice_T-2*B
                ts = []
                for row in rows:
                    q = next((k for k in range(4)
                              if 2*(sums[k]-row[k]) <= twice_d), None)
                    defaults += q is None
                    ts.append(3 if q is None else q)
                value = sum(r[k] for r,k in zip(rows,ts))
                t = max(ts)
                at = [r for r,k in zip(rows,ts) if k==t]
                jumps = [r[t-1]-r[t] if t else 0 for r in at]
                penalty = sum(jumps)-max(jumps)
                tied += penalty > 0
                count += 1
                assert 2*value <= min(twice_T, 2*sums[0])
                assert 2*value >= min(2*sums[0], twice_d - 2*penalty)
                if t:
                    assert 2*value >= twice_d - 2*sum(jumps) + 2*max(r[t-1] for r in at)
                strict += 2*value < min(2*sums[0], twice_d)
    assert tied and defaults and strict
    print(f'{count} cases, {tied} positive tie penalties, '
          f'{strict} failures without penalty, {defaults} fallback thresholds')


def rank_check():
    count = 0
    for N in range(2, 13):
        for m in range(N+1):
            ranks = list(range(1, m+1)) + [0]*(N-m)
            for twice_T in range(2*N):
                errors = 0
                for i, x in enumerate(ranks):
                    t = next((k for k in range(m+1) if 2*(1+sum(
                        y > k for j,y in enumerate(ranks) if j != i
                    )) <= twice_T), m)
                    errors += x > t
                assert errors == min(m,twice_T//2)
                count += 1
    print(f'{count} rank cases')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run without -O so assertions are enabled.')
    regression()
    finite_paths()
    rank_check()
    print('PASS')
