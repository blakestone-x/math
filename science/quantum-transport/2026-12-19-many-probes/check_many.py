"""Exact leading balances, disjoint crossing centers, Jacobian factors and cut counts.
Python 3.11+, standard library. These finite checks do not certify the limits.
"""

import itertools
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Use Python without -O to keep checks enabled")


def check(p, q, e):
    """Construct signed currents and reconstruct crossing centers from states."""
    m = p + q
    assert (p, q) == (1, 2) or min(p, q) >= 2
    H = [("H", i) for i in range(p+1)]
    C = [("C", j) for j in range(q+1)]
    s = {u: e*i for i, u in enumerate(H)}
    s.update({u: 1-e*j for j, u in enumerate(C)})

    def offset(i, n):
        return i**2 if i < n else -sum(k**2 for k in range(1, n))

    gamma = 1 if m == 3 else m**6
    r = {u: (i*e**4 if m == 3 else e**2 * offset(i, p))
         for i, u in enumerate(H)}
    r.update({u: e**2 * gamma * offset(j, q) for j, u in enumerate(C)})

    def z(u, v):
        assert s[v] > s[u]
        return (r[u] - r[v]) / (s[v] - s[u])

    flow = {(u,v): s[v]-s[u] for u in H for v in C}

    def star(group, other_count, reverse):
        n = len(group) - 1
        scale = 1 - e * other_count / 2
        eps = e / scale
        R = (other_count + 1) * scale
        A = -offset(n, n)

        def add(i, j, current):
            u, v = group[i], group[j]
            edge = (v, u) if reverse else (u, v)
            assert edge not in flow
            flow[edge] = R * current

        at_hub = 1 - eps*n
        for i in range(1, n):
            B = F(i*(n-i), n*i+A)
            add(0, i, 1-eps*i-B)
            add(i, n, -B)
            at_hub += B
        add(0, n, at_hub)

    if m >= 4:
        star(H, q, False)
        star(C, p, True)
    else:
        a, b = H
        c, d, f = C
        U = -3*e**3*(1-e)/(z(b,d)+e**3)
        R = 3-6*e+U
        W = e**3*R/z(a,d)
        flow[b,d] += U
        flow[a,d] += W
        flow[a,b] = R
        R1 = sum(flow[u,d] for u in H)
        R2 = sum(flow[u,f] for u in H)
        M1 = sum(flow[u,d]*z(u,d) for u in H)
        Y = (M1-e*R1)/(3*e)
        flow[f,d] = Y
        flow[d,c] = R1+Y
        flow[f,c] = R2-Y

    J = dict.fromkeys(s, F(0))
    Z = dict.fromkeys(s, F(0))
    centers = set()
    for (u,v), current in flow.items():
        x = z(u,v)
        assert current and x not in centers
        centers.add(x)
        J[u] += current
        J[v] -= current
        Z[u] += current*x
        Z[v] -= current*x

    assert len(flow) == (p+1)*(q+1)+2*m-2
    assert all(flow[u,v] > 0 for u in H for v in C)
    assert J[H[0]] == -J[C[0]] == sum(flow[u,v] for u in H for v in C)
    assert not any(Z.values())
    for u in H[1:] + C[1:]:
        assert J[u] == 0
        assert flow[H[0],u] and flow[u,C[0]]
        assert z(H[0],u) != z(u,C[0])


def main():
    for k in range(2, 26):
        check(1, 2, F(1, 10**k))
    print("PASS  24 three-probe cases")
    cases = list(itertools.product(range(2, 13), repeat=2))
    for p, q in cases:
        check(p, q, F(1, (p+q)**16))
    print(f"PASS  {len(cases)} two-group cases")
    for m in range(3, 101):
        p = m // 2
        q = m - p
        assert max((n+1)*(m-n+1) for n in range(m+1)) == (p+1)*(q+1) == (m+2)**2//4
    print("PASS  unit-mode cut counts for m=3..100")


if __name__ == "__main__":
    main()
