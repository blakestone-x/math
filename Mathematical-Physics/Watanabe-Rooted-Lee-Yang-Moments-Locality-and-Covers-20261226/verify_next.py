"""Exact R and R+1 checks. Python 3.10+ standard library, no external files.

An edge (u,v,p,tau) has p=exp(-2J). Its lift sends (u,s) to (v,tau[s]).
The first calculation enumerates spins directly. The second enumerates
projected edge sets and every labelled split of a duplicated vertex.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb, prod


def spin_coefficients(n, edges, degree):
    """All rooted g(w) by extraction in the ordinary activity z=exp(-2h)."""
    a = [Q(0)] * (degree + 1)
    numerators = [[Q(0)] * (degree + 1) for _ in range(n)]
    for spins in product((1, -1), repeat=n):
        k = spins.count(-1)
        if k > degree:
            continue
        weight = prod((p for u, v, p in edges if spins[u] != spins[v]), start=Q(1))
        a[k] += weight
        for row, spin in zip(numerators, spins):
            row[k] += spin * weight
    assert a[0] == 1
    # (1+z)N_i(z)=(1-z)A(z) sum q_k (4z/(1+z)^2)^k.
    # Solve the triangular system in z without computing an inverse series.
    denominator = [a[j] - (a[j-1] if j else 0) for j in range(degree+1)]
    basis = []
    for k in range(degree+1):
        series = [Q(0)] * k
        for j in range(k, degree+1):
            limit = j-k if k else 0
            series.append(4**k * sum(
                denominator[j-k-t] * (-1)**t * (comb(2*k+t-1, t) if t else 1)
                for t in range(limit+1)))
        basis.append(series)
    out = []
    for row in numerators:
        q = []
        for j in range(degree+1):
            rhs = row[j] + (row[j-1] if j else 0)
            q.append((rhs - sum(q[k]*basis[k][j] for k in range(j))) / basis[j][j])
        out.append(q)
    return out


def components(vertices, edges):
    groups = [{u} for u in vertices]
    for u, v, *_ in edges:
        merged = set()
        rest = []
        for group in groups:
            if u in group or v in group:
                merged.update(group)
            else:
                rest.append(group)
        groups = rest + [merged]
    return groups


def placements(vertices, edges, root, sheet, m):
    """Brute force all sheet assignments with the chosen root prescribed."""
    rest = sorted(set(vertices) - {root})
    for assignment in product(range(m), repeat=len(rest)):
        lifts = dict(zip(rest, assignment))
        lifts[root] = sheet
        if all(tau[lifts[u]] == lifts[v] for u, v, p, tau in edges):
            yield lifts


def splits(U, F, v, root, sheet, m):
    """Keep the label v on copy one, use -1 as the label of copy two."""
    incident = [e for e in F if v in e[:2]]
    others = [e for e in F if v not in e[:2]]
    separated = lifted = 0
    for bits in product((v, -1), repeat=len(incident)):
        split = others + [(copy if i == v else i, copy if j == v else j, p, tau)
                          for (i, j, p, tau), copy in zip(incident, bits)]
        groups = components(U | {-1}, split)
        if len(groups) != 1:
            assert len(groups) == 2 and all(not {v, -1} <= g for g in groups)
            separated += 1
        else:
            lifts = list(placements(U | {-1}, split, root, sheet, m))
            assert len(lifts) <= 1 and all(y[v] != y[-1] for y in lifts)
            lifted += len(lifts)
    assert separated == 2**len(components(U - {v}, others))
    return separated, lifted


def predict(n, edges, m, root, sheet):
    b = [prod((p for u, v, p, _ in edges if j in (u, v)), start=Q(1))
         for j in range(n)]
    terms = []
    for k in range(1, len(edges)+1):
        for F in combinations(edges, k):
            U = {i for e in F for i in e[:2]}
            if root not in U or len(components(U, F)) != 1:
                continue
            if any(placements(U, F, root, sheet, m)):
                continue
            weight = prod(b[i] for i in U) * prod(p**(-2)-1 for _, _, p, _ in F)
            terms.append((U, F, weight))
    R = min(len(U) for U, _, _ in terms)
    leading = sum(w for U, _, w in terms if len(U) == R)
    squarefree = sum((w for U, _, w in terms if len(U) == R+1), start=Q(0))
    repeated = Q(0)
    worst = Q(0)
    for U, F, weight in terms:
        if len(U) != R:
            continue
        cost = Q(0)
        for v in U:
            sep, lift = splits(U, F, v, root, sheet, m)
            cost += b[v] * (1 + int(v == root)) * (sep + lift) / 2
        worst = max(worst, cost)
        repeated += weight * cost
    compensation = (2*R+2) * leading
    assert 0 < repeated < compensation
    return (R, 2*leading/4**R, 2*(squarefree + compensation - repeated)/4**(R+1),
            squarefree, worst)


def check(name, n, m, edges, parallel=False):
    base = spin_coefficients(n, [(i, j, p) for i, j, p, _ in edges], n+1)
    cover = spin_coefficients(n*m, [(i+s*n, j+tau[s]*n, p)
                                   for i, j, p, tau in edges for s in range(m)], n+1)
    squarefree_roots = 0
    orders = set()
    for x in range(n*m):
        s, a = divmod(x, n)
        R, d0, d1, squarefree, worst = predict(n, edges, m, a, s)
        orders.add(R)
        gaps = [q-p for q, p in zip(cover[x], base[a])]
        assert gaps[:R] == [0]*R
        assert gaps[R:R+2] == [d0, d1] and d0 > 0 and d1 > 0
        squarefree_roots += int(squarefree > 0)
        if x == 0:
            print(name, f"root {a} sheet {s}, R={R}, gaps {d0} and {d1}")
            if parallel:
                assert worst == 7*Q(99, 100)**4 > 2*R+2
                print(f"  individual cost {worst} exceeds {2*R+2}, aggregate passes")
    if not parallel:
        assert squarefree_roots > 0
    print(f"  verified {n*m} roots, orders {sorted(orders)}, "
          f"{squarefree_roots} with a positive squarefree term at R+1")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    star = []
    for j in range(1, 5):
        tau = list(range(5))
        tau[0], tau[j] = j, 0
        star.append((0, 1, Q(99, 100), tuple(tau)))
    check("four transpositions", 2, 5, star, parallel=True)
    identity = (0, 1, 2)
    triangle = [(0, 1, Q(1, 2), identity), (0, 1, Q(1, 3), (1, 0, 2)),
                (1, 2, Q(2, 3), identity), (2, 0, Q(3, 5), (0, 2, 1))]
    check("nonregular triangle", 3, 3, triangle)
    check("nonregular with pendant", 4, 3, triangle+[(1, 3, Q(4, 7), identity)])
