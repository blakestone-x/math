"""Rooted scalar tests. Vertices 0,...,n, with root 0. Python 3.10+, stdlib only.

Explicit panels stand for all their subsets. Prices for the implicit family
are nonnegative integers. All cutoffs are exact integers or math.inf.
"""
from heapq import heappop, heappush
from math import inf, sqrt


def edge(i, j):
    return (i, j) if i < j else (j, i)


class Basis:
    """Binary row reduction, optionally carrying one sign bit per row."""

    def __init__(self):
        self.rows = {}

    def reduce(self, row):
        sign = 0
        while row:
            pivot = row.bit_length()
            if pivot not in self.rows:
                break
            vector, value = self.rows[pivot]
            row ^= vector
            sign ^= value
        return row, sign

    def add(self, row, sign=0):
        left, value = self.reduce(row)
        if left:
            self.rows[left.bit_length()] = left, sign ^ value
        elif value != sign:
            raise ValueError("Inconsistent signs")

    def __contains__(self, row):
        return self.reduce(row)[0] == 0

    def value(self, row):
        left, sign = self.reduce(row)
        if left:
            raise KeyError("Cycle outside observed span")
        return sign


class Graph:
    def __init__(self, n, edges):
        self.n = n
        self.vertices = set(range(n + 1))
        self.neighbors = {i: set() for i in self.vertices}
        self.bits = {}
        for i, j in sorted(set(edge(*e) for e in edges)):
            if not 0 <= i < j <= n:
                raise ValueError("Invalid edge")
            self.bits[i, j] = 1 << len(self.bits)
            self.neighbors[i].add(j)
            self.neighbors[j].add(i)

    def tree(self, start=0, panel=None, prices=None):
        """Dijkstra using doubled lengths. Return costs and path edge masks."""
        w = [1] * (self.n + 1) if prices is None else prices
        allowed = self.vertices if panel is None else set(panel) | {start}
        dist, paths = {start: 0}, {start: 0}
        queue = [(0, start)]
        while queue:
            d, i = heappop(queue)
            if d != dist[i]:
                continue
            for j in self.neighbors[i] & allowed:
                cost = d + w[i] + w[j]
                if cost < dist.get(j, inf):
                    dist[j] = cost
                    paths[j] = paths[i] ^ self.bits[edge(i, j)]
                    heappush(queue, (cost, j))
        return dist, paths

    def rows(self, paths):
        for (i, j), bit in self.bits.items():
            if i in paths and j in paths:
                yield (i, j), paths[i] ^ paths[j] ^ bit

    def edges_of(self, mask):
        return [e for e, bit in self.bits.items() if bit & mask]

    def _length(self, visible, span):
        dist, paths = self.tree()
        if len(paths) != len(self.vertices):
            raise ValueError("The cutoff assumes connected support")
        return min(((dist[i] + dist[j]) // 2 + 1
                    for (i, j), cycle in self.rows(paths)
                    if (cycle and cycle not in span)
                    or (not cycle and (i, j) not in visible)), default=inf)

    def explicit(self, panels):
        """Return L for a family given by a list of its maximal tests."""
        span, visible, covered = Basis(), set(), {0}
        for panel in panels:
            panel = set(panel)
            covered.update(panel)
            _, paths = self.tree(panel=panel)
            for e, row in self.rows(paths):
                visible.add(e)
                span.add(row)
        if covered != self.vertices:
            raise ValueError("Panels must include every singleton")
        return self._length(visible, span)

    def candidates(self, prices):
        """Return edge costs and Horton cycle costs on the reached component."""
        w = list(prices)
        if len(w) != self.n + 1 or w[0] or any(
                type(v) is not int or v < 0 for v in w):
            raise ValueError("Need [0, w1,...,wn] with nonnegative integer prices")
        dist, _ = self.tree(prices=w)
        p = {v: (d - w[v]) // 2 for v, d in dist.items()}
        edges = {(i, j): min(p[i], p[j]) + w[i] + w[j]
                 for i, j in self.bits if i in p}
        cycles = {}
        for v in p:
            _, paths = self.tree(start=v, prices=w)
            for _, row in self.rows(paths):
                if row and row not in cycles:
                    nodes = {i for e in self.edges_of(row) for i in e}
                    cycles[row] = sum(w[i] for i in nodes) + min(p[i] for i in nodes)
        return edges, cycles

    def sweep(self, prices=None):
        """List (smallest budget, L) only at changes. Default unit prices."""
        w = [0] + [1] * self.n if prices is None else list(prices)
        edges, cycles = self.candidates(w)
        budgets = {max(w)} | set(edges.values()) | set(cycles.values())
        result, visible, span = [], set(), Basis()
        for cost in sorted(b for b in budgets if b >= max(w)):
            visible.update(e for e, price in edges.items() if price <= cost)
            for row, price in cycles.items():
                if price <= cost:
                    span.add(row)
            length = self._length(visible, span)
            if not result or result[-1][1] != length:
                result.append((cost, length))
        return result

    def vanishing(self, allowed):
        """L_* by simple-path enumeration. Exponential. Use on small graphs."""
        if len(self.tree()[0]) != self.n + 1:
            raise ValueError("The cutoff assumes connected support")
        if not all(allowed({i}) for i in range(1, self.n + 1)):
            raise ValueError("All singleton tests must be available")
        best = inf
        stack = [(0,)]
        while stack:
            path = stack.pop()
            depth = len(path) - 1
            tip = path[-1]
            if not allowed(set(path[1:])):
                best = min(best, 2 * depth)
                for j, u in enumerate(path[:-2]):
                    if u in self.neighbors[tip]:
                        best = min(best, depth + j + 1)
            if depth + 2 < best:
                stack.extend(path + (i,) for i in self.neighbors[tip].difference(path))
        return best


def inverse_diameter(length, a, b):
    if not 0 < a < b or length < 3:
        raise ValueError("Require 0 < a < b and return length >= 3")
    if length == inf:
        return 0.0
    return (1/a - 1/b) * ((sqrt(b) - sqrt(a))/(sqrt(b) + sqrt(a))) ** (length - 3)


if __name__ == "__main__":
    square = [(0, 1), (1, 2), (2, 3), (3, 0), (0, 4), (4, 5), (5, 6)]
    for root in (0, 4):
        swap = {root: 0, 0: root}
        graph = Graph(6, [(swap.get(i, i), swap.get(j, j)) for i, j in square])
        print("Root", root, "budget and length", graph.sweep())
