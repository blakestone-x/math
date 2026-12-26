"""Independent walk equations versus the pendant-triangle formula.

Only the last two display tables use floating point (to print logarithms
and residuals). The comparisons of costs and the direct solves are exact.
"""
from fractions import Fraction as Q
from functools import cache
from math import isqrt, log2, sqrt

import networkx as nx
import sympy as sp


def groups(t, k):
    """For powers of two, use the actual repeated bisection order."""
    if k == 1:
        return [t]
    if k % 2 == 0:
        return groups(t//2, k//2) + groups(t-t//2, k//2)
    return [t//k + (i < t % k) for i in range(k)]


def score(n, t, k, regroup=False):
    """Exact deficit for a k-way root above t triangle terminals.

    Each remaining branch is binary. Long arms precede short ones in DFS.
    Compute all bridge costs with denominator N^2, caching repeated subtrees.
    """
    if regroup:
        assert k == 32
    m = n-4*t+(20 if regroup else k-1)
    N = 2*(n+t-1)
    assert m >= 0 and t >= k >= 2
    length, extra = divmod(m, t)

    @cache
    def part(leaves, longer):
        # Return total degree below the incoming bridge and the sum of
        # scaled costs on that bridge and all descendant bridges.
        if leaves == 1:
            size = length+longer
            # Sum of 2*(7+2j)*(N-7-2j) over j=0,...,size.
            a = size+1
            b = size*a//2
            c = size*a*(2*size+1)//6
            return 7+2*size, 2*N*(7*a+2*b)-2*(49*a+28*b+4*c)
        first = leaves//2
        x, s = part(first, min(first, longer))
        y, u = part(leaves-first, max(0, longer-first))
        d = x+y+3
        return d, s+u+2*d*(N-d)

    slots = []
    for leaves in groups(t, k):
        slots.append(part(leaves, min(leaves, extra)))
        extra = max(0, extra-leaves)
    cuts = sum(b for d, b in slots)
    if regroup:
        # The prefix has 12 internal vertices, then 32 binary subtrees.
        volume = 11
        for start in range(0, 32, 3):
            block = slots[start:start+3]
            degree_sum = 1+len(block)+sum(d for d, b in block)
            volume += degree_sum
            cuts += 2*degree_sum*(N-degree_sum)
        penalty = Q(9*8, 6*11)+10*Q(1, 12)
    else:
        volume = k+sum(d for d, b in slots)
        penalty = Q((k-2)*(k-3), 6*k)
    assert volume == N and extra == 0
    return Q(2*t+4, 3) - Q(2*(n-2*t)-1, N) + Q(cuts-13*t, N*N) + penalty


def explicit(n, t, k):
    """Build the actual unweighted simple graph for a direct arc solve."""
    G = nx.Graph()
    G.add_node(0)
    m, extra = divmod(n-4*t+k-1, t)

    def child(parent):
        v = len(G)
        G.add_edge(parent, v)
        return v

    def add(parent, leaves):
        nonlocal extra
        v = child(parent)
        if leaves > 1:
            add(v, leaves//2)
            add(v, leaves-leaves//2)
        else:
            for _ in range(m+(extra > 0)):
                v = child(v)
            extra -= 1
            G.add_edge(child(v), child(v))

    for t0 in groups(t, k):
        add(0, t0)
    assert len(G) == n and G.size() == n+t-1 and min(dict(G.degree()).values()) >= 2
    return G


def from_arcs(G):
    """Stationary hits by grounding, trace by centered fundamental matrix."""
    arcs = list(G.to_directed().edges)
    n, N = len(G), len(arcs)
    P = sp.zeros(N)
    for i, (u, v) in enumerate(arcs):
        for j, (w, x) in enumerate(arcs):
            if v == w and u != x:
                P[i, j] = sp.Rational(1, G.degree(v)-1)
    A = sp.eye(N)-P
    U = sp.ones(N)/N
    Z = (A+U).inv(method="DM")-U
    hit = trace = 0
    for target in G:
        out = [i for i, e in enumerate(arcs) if e[0] == target]
        live = [i for i, e in enumerate(arcs) if e[0] != target]
        fundamental = A.extract(live, live).inv(method="DM")
        hit += sum(fundamental)*len(out)/(N*N)
        trace += sum(Z.extract(out, out))/len(out)
    return Q(sp.Rational(n, 2)-hit+trace)


if __name__ == "__main__":
    print("n t k exact_deficit (direct killed arc solves and cut formula)")
    for n, t, k in [(7, 2, 2), (10, 2, 2), (12, 3, 2), (15, 4, 3),
                    (17, 4, 4), (21, 5, 2), (24, 6, 5)]:
        D = from_arcs(explicit(n, t, k))
        assert D == score(n, t, k)
        print(n, t, k, D, flush=True)

    print("n t residual_root2 residual_root16 residual_groups saving (limit 20143/8448)")
    for i in range(3, 13):
        n = 10**i
        t = isqrt(3*n//2)
        d, e = score(n, t, 2), score(n, t, 16)
        c = score(n, t, 32, regroup=True)
        assert e < d
        lead = sqrt(8*n/3)+log2(n)
        print(n, t, f"{d-lead:.7f} {e-lead:.7f} {c-lead:.7f} {float(d-c):.7f}")
    assert abs(d-c-Q(20143, 8448)) < Q(1, 10000)

    print("k h residual predicted_limit")
    for k in (2, 3, 8, 15, 16, 17, 32):
        limit = log2(1.5)-10/9-2*log2(k)-4/k+(k-2)*(k-3)/(6*k)
        for h in (5, 11, 17):
            t = k*2**h
            n = (2*t*t+1)//3
            residual = score(n, t, k)-sqrt(8*n/3)-log2(n)
            print(k, h, f"{residual:.7f} {limit:.7f}")
        assert abs(residual-limit) < 0.002
