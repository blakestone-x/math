#!/usr/bin/env python3
"""Independent exact check of three-copy continuant divisor using explicit Laplacians.

Requires Python 3 and SymPy. Expected output: 148 direct exact checks.
This checks small instances only; the general proof is the invariant-space identity.
"""
import itertools
import sympy as s

count = 0
for m in (2, 3, 4):
    for q in (1, 2, 3):
        for w in itertools.product(range(2, q + 2), repeat=m):
            N = 3 * m + q
            L = s.zeros(N)

            def edge(i, j):
                assert i != j and L[i, j] == 0
                L[i, i] += 1
                L[j, j] += 1
                L[i, j] -= 1
                L[j, i] -= 1

            def u(c, i):
                return q + c * m + i

            for j in range(1, q):
                edge(0, j)
            for c in range(3):
                for i in range(m - 1):
                    edge(u(c, i), u(c, i + 1))
                for i in range(m):
                    h = w[i] - (1 if i in (0, m - 1) else 2)
                    for j in range(h):
                        edge(u(c, i), j)
            edge(u(0, m - 1), u(1, m - 1))
            Q = L[1:, 1:]

            a, b = 1, 0
            for wi in w:
                a, b = wi * a - b, a
            D = a * (a + 2 * b)
            T = int(Q.det())
            assert T % D == 0 and T > 0

            recovered = []
            aa, bb = a, b
            for _ in w:
                c = (aa + bb - 1) // bb
                recovered.append(c)
                aa, bb = bb, c * bb - aa
            assert tuple(reversed(recovered)) == w
            count += 1
print(count, "direct exact Laplacian division and code recovery checks")
