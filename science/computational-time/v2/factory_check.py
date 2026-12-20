"""Finite tests of the Poisson clock construction. Python 3.10+, standard library.
Run with python3 factory_check.py. No files written. Numerical checks are not proofs.
"""
from decimal import Decimal as D, localcontext
from fractions import Fraction as F
from math import ceil, factorial


def build(alpha, lam, J, H):
    """Decision probabilities, via incoming mass minus stop mass.

    E_f is [z^f] exp(-lam (1-z)^alpha).  D_f(m) is
    [z^f] (1-z)^(alpha*m-ceil(alpha*m)).  All calculations use Decimal.
    """
    a = D(alpha.numerator) / alpha.denominator
    b = [D(0), a]
    for f in range(2, H + 1):
        b.append(b[-1] * (f - 1 - a) / f)
    e = [(-lam).exp()]
    for f in range(1, H + 1):
        e.append(lam * sum(i * b[i] * e[f-i] for i in range(1, f + 1)) / f)
    tables = []
    upper_m = int(J / alpha)
    stops = [[] for _ in range(J + 1)]
    for m in range(upper_m + 1):
        j = ceil(m * alpha)
        beta = j - m * alpha
        beta = D(beta.numerator) / beta.denominator
        # Recurrence for multiplying e(z) by (1-z)^(-beta).
        # Plain convolution, distinct from the integral formula in factory.md.
        d = [D(1)]
        for f in range(1, H + 1):
            d.append(d[-1] * (beta + f - 1) / f)
        scale = lam**m / factorial(m)
        series = [scale * sum(d[i] * e[f-i] for i in range(f + 1))
                  for f in range(H + 1)]
        stops[j].append((m, series))
    prev = None
    for j in range(J + 1):
        row, this = [], []
        for f in range(H + 1):
            incoming = prev[f] if j else D(f == 0)
            if f:
                incoming += this[-1]
            out = [(m, s[f]) for m, s in stops[j]]
            query = incoming - sum(c for m, c in out)
            assert incoming > 0 and query >= 0 and all(c >= 0 for m, c in out)
            assert all(ceil(alpha*m) == j for m, c in out)
            this.append(query)
            row.append(([(m, c / incoming) for m, c in out], query / incoming))
        prev = this
        tables.append(row)
    return tables, upper_m


def propagate(tables, upper_m, p):
    """Forward simulation of ALL paths up to a rectangular boundary.

    Returns subprobabilities, expected queries spent before exit, and mass exiting.
    Each stage uses the same precomputed transitions for every tested p.
    """
    J, H = len(tables)-1, len(tables[0])-1
    visits = [[D(0)]*(H+2) for _ in range(J+2)]
    visits[0][0] = D(1)
    outputs = [D(0)] * (upper_m+1)
    queries = D(0)
    for j, row in enumerate(tables):
        for f, (stops, go) in enumerate(row):
            mass = visits[j][f]
            for m, ratio in stops:
                outputs[m] += mass * ratio
            queries += mass * go
            visits[j+1][f] += mass * go * p
            visits[j][f+1] += mass * go * (1-p)
    escape = sum(visits[-1]) + sum(row[-1] for row in visits[:-1])
    assert abs(sum(outputs) + escape - 1) < D("1e-95")
    return outputs, queries, escape


def reference(alpha, lam, p):
    """Direct target Poisson PMF, and minimum cost from its moment."""
    a = D(alpha.numerator) / alpha.denominator
    mean = lam * p**a
    prob = [(-mean).exp()]
    for m in range(1, 151):
        prob.append(prob[-1] * mean / m)
    cost = sum(v * ceil(alpha*m) for m, v in enumerate(prob)) / p
    if alpha == F(1,2):
        exact = (mean/2 + (1-(-2*mean).exp())/4)/p
        assert abs(cost-exact) < D("1e-95")
    if alpha == 1:
        assert abs(cost-lam) < D("1e-95")
    return prob, cost


def check():
    J, H = 22, 190
    max_output, max_cost, max_left = D(0), D(0), D(0)
    cases = 0
    for alpha in [F(1), F(1,2), F(1,3), F(2,3), F(3,4)]:
        for lam in [D("0.5"), D("2")]:
            tables, upper = build(alpha, lam, J, H)
            for p in [D("0.25"), D("0.5"), D("0.9"), D("1")]:
                outputs, queries, escape = propagate(tables, upper, p)
                ref, cost = reference(alpha, lam, p)
                lost = [v-w for v,w in zip(ref, outputs)] + ref[len(outputs):]
                assert min(lost) >= -D("1e-95") and cost >= queries-D("1e-95")
                max_output = max(max_output, *[abs(x) for x in lost])
                max_cost = max(max_cost, abs(queries-cost))
                max_left = max(max_left, escape)
                cases += 1
    print(f'{cases} deterministic comparisons, {10*(J+1)*(H+1)} decision states')
    print(f'Maximum single PMF entry error {max_output:.4E}')
    print(f'Maximum escaping probability {max_left:.4E}')
    print(f'Maximum expected-cost error {max_cost:.4E}')
    assert max(max_output, max_cost, max_left) < D("1e-11")
    print("PASS")


if __name__ == "__main__":
    with localcontext() as context:
        context.prec = 200
        check()
