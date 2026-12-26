"""Adaptive exact decoder for a cardinality budget and rational systems.

Keys (i,j), i<=j. 0 is the target, sensors are 1..n. Absent weights mean
zero. No floating point arithmetic is used. The measured models are assumed
to be positive definite with rational weights, including g. This reference
implementation uses common loads 0 and 1. See the manuscript for generality.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import isqrt

from cutoff import Basis, Graph, edge


def gain(weights, sensors, load=0):
    """Scalar Schur response by unpivoted symmetric elimination."""
    nodes = [0] + sorted(sensors)
    a = [[Q(weights.get(edge(i, j), 0)) for j in nodes] for i in nodes]
    a[0][0] = Q(0)
    for i in range(len(nodes) - 1, 0, -1):
        pivot = a[i][i] + Q(load)
        if pivot <= 0:
            raise ValueError("Nonpositive pivot")
        for j in range(i):
            for l in range(i):
                a[j][l] -= a[j][i] * a[i][l] / pivot
    return -a[0][0]


def _root(x):
    y = Q(isqrt(x.numerator), isqrt(x.denominator))
    if y*y != x:
        raise ValueError("Require rational, noise-free weights")
    return y


def _split(graph, mask):
    """Split at one chord, or return None."""
    neighbors = {}
    for i, j in graph.edges_of(mask):
        neighbors.setdefault(i, set()).add(j)
        neighbors.setdefault(j, set()).add(i)
    for i in sorted(neighbors):
        for j in sorted(graph.neighbors[i].intersection(neighbors) - neighbors[i]):
            arc = graph.bits[edge(i, j)]
            prev, now = i, min(neighbors[i])
            while True:
                arc ^= graph.bits[edge(prev, now)]
                if now == j:
                    return arc, mask ^ arc
                prev, now = now, next(iter(neighbors[now] - {prev}))
    return None


class Decoder:
    def __init__(self, n, k, read):
        """read(frozenset of sensor indices, load) returns an exact rational."""
        if not 1 <= k <= n:
            raise ValueError("Require 1 <= k <= n")
        self.n, self.k = n, k
        self.observed = {}
        self.mag = {}
        self.paths = {0: (0,)}
        self.signs = Basis()

        def query(panel):
            key = frozenset(panel)
            if not 1 <= len(key) <= k or 0 in key:
                raise ValueError("Out-of-budget probe")
            if key not in self.observed:
                self.observed[key] = tuple(Q(read(key, t)) for t in (0, 1))
            return self.observed[key]

        def peel(path, extra):
            values = list(query(path[1:] + extra))
            for i, j in zip(path, path[1:]):
                for t in (0, 1):
                    values[t] = self.mag[j, j] + t - self.mag[edge(i, j)]**2 / values[t]
            return values

        layer = [0]
        for depth in range(k):
            unseen = sorted(set(range(1, n+1)).difference(self.paths))
            for u in layer:
                for v in unseen:
                    h0, h1 = peel(self.paths[u], (v,))
                    if h0:
                        w2 = 1 / (1/h1 - 1/h0)
                        self.mag[v, v] = w2/h0
                        self.mag[edge(u, v)] = _root(w2)
                        self.paths.setdefault(v, self.paths[u] + (v,))
            for u, v in combinations(layer, 2):
                path = self.paths[u]
                parent = path[-2]
                b = self.mag.get(edge(parent, v), Q(0))
                if not b:
                    h0, _ = peel(path, (v,))
                    x2 = h0 * self.mag[v, v]
                else:
                    a = self.mag[edge(parent, u)]
                    h = peel(path[:-1], (u, v))
                    residuals = []
                    for t in (0, 1):
                        p = self.mag[u, u] + t
                        q = self.mag[v, v] + t
                        residuals.append(q*a*a + p*b*b - h[t]*p*q)
                    x2 = (residuals[1] - residuals[0]) / (h[0] - h[1])
                if x2:
                    self.mag[edge(u, v)] = _root(x2)
            layer = [v for v in unseen if v in self.paths]
            if not layer:
                break

        self.graph = Graph(n, [e for e in self.mag if e[0] != e[1]])
        _, candidates = self.graph.candidates([0] + [1]*n)
        for initial in sorted(candidates, key=lambda c: (candidates[c], c)):
            if candidates[initial] > k:
                break
            while initial not in self.signs:
                row = initial
                while (split := _split(self.graph, row)) is not None:
                    row = next(c for c in split if c not in self.signs)
                cycle = {v for e in self.graph.edges_of(row) for v in e}
                path = min((self.paths[v] for v in cycle), key=len)
                panel = (cycle | set(path)) - {0}
                target = query(panel)
                matches = []
                for sign in (0, 1):
                    trial = Basis()
                    trial.rows = self.signs.rows.copy()
                    trial.add(row, sign)
                    model, vertices = self._local(panel, trial)
                    try:
                        values = tuple(gain(model, vertices, t) for t in (0, 1))
                    except ValueError:  # trial sensor block is not positive definite
                        continue
                    if values == target:
                        matches.append(sign)
                if len(matches) != 1:
                    raise ArithmeticError("Cycle sign did not resolve uniquely")
                self.signs.add(row, matches[0])

    def _local(self, panel, signs):
        _, paths = self.graph.tree(panel=panel)
        vertices = set(paths) - {0}
        model = {(i, i): self.mag[i, i] for i in vertices}
        for e, cycle in self.graph.rows(paths):
            model[e] = (-1)**signs.value(cycle) * self.mag[e]
        return model, vertices

    def predict(self, panel, load=0):
        panel = set(panel)
        if len(panel) > self.k or not panel <= set(range(1, self.n + 1)) or load < 0:
            raise ValueError("Invalid panel or load")
        model, vertices = self._local(panel, self.signs)
        return gain(model, vertices, load)
