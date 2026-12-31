#!/usr/bin/env python3
"""Exact dual-gap certificate checker; no numerical linear algebra needed.

Format: vertices indexed 0..n-1, potential list, each undirected edge has
v, w, weight, eta (two directed norm multipliers), xi (cross multiplier).
Rationals may be integers or strings such as "3/2".
"""
from fractions import Fraction as Q
import json
import sys


def psd(matrix):
    """Exact symmetric Schur elimination, including singular pivots."""
    a = [list(map(Q, row)) for row in matrix]
    while a:
        n = len(a)
        if any(a[i][i] < 0 for i in range(n)):
            return False
        for i in range(n):
            if a[i][i] == 0 and any(a[i][j] != 0 for j in range(n)):
                return False
        pivots = [i for i in range(n) if a[i][i] > 0]
        if not pivots:
            return True
        p = pivots[0]
        rest = [i for i in range(n) if i != p]
        a = [[a[i][j] - a[i][p] * a[p][j] / a[p][p]
              for j in rest] for i in rest]
    return True


def blocks(cert):
    q = list(map(Q, cert["potential"]))
    n = len(q)
    if n == 0:
        raise ValueError("at least one vertex is required")
    lam, t = Q(cert["lambda"]), Q(cert["t"])
    incidence = [[] for _ in q]
    directed = []
    for e in cert["edges"]:
        v, w, h = int(e["v"]), int(e["w"]), Q(e["weight"])
        if not (0 <= v < n and 0 <= w < n and h > 0):
            raise ValueError("invalid edge")
        eta1, eta2 = map(Q, e["eta"])
        xi = Q(e["xi"])
        # Separate incidence indices even for a loop.
        i = len(incidence[v]) + 1
        incidence[v].append(h)
        j = len(incidence[w]) + 1
        incidence[w].append(h)
        directed.append((v, i, w, j, eta1, eta2, xi))
    result = []
    for v, row in enumerate(incidence):
        z = [lam - q[v]] + [-h for h in row]
        b = [[u * w for w in z] for u in z]
        b[0][0] -= t
        result.append(b)
    for v, i, w, j, eta1, eta2, xi in directed:
        # subtract directed norm difference multipliers
        result[v][i][i] -= eta1
        result[w][0][0] += eta1
        result[w][j][j] -= eta2
        result[v][0][0] += eta2
        # subtract reciprocal cross difference multiplier
        result[v][0][i] -= xi / 2
        result[v][i][0] -= xi / 2
        result[w][0][j] += xi / 2
        result[w][j][0] += xi / 2
    return result


def verify(cert):
    return all(psd(b) for b in blocks(cert))


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("usage: python check_certificate.py certificates.json")
    data = json.load(open(sys.argv[1], encoding="utf-8"))
    if isinstance(data, dict):
        data = [data]
    for cert in data:
        if not verify(cert):
            raise SystemExit(f"FAIL: {cert.get('name', 'unnamed')}")
        print(f"PASS: {cert.get('name', 'unnamed')}; squared distance >= {Q(cert['t'])}")
