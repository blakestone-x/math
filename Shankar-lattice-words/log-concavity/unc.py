"""Leading counts before excluding nonpositive b."""
from math import comb


def lead(limit):
    a = [0] * (limit + 1)
    for h in range(limit + 1):
        M = []
        for i in range(limit - h + 1):
            m = 0
            for r in range(h + 1):
                ballot = comb(2*i+r, i) - (comb(2*i+r, i-1) if i else 0)
                m += comb(2*i+h, h-r) * ballot
            M.append(m)
        for i in range(limit - h + 1):
            for j in range(limit - h - i + 1):
                a[i+j+h] += M[i] * M[j]
    return a
