"""Finite-catalogue closure and failure extraction in the original gram basis."""
from dataclasses import dataclass
from functools import reduce
from operator import xor
from witness_codec import (Bubble, check_header, components, require, source_index,
                           substrings, validate)


@dataclass(frozen=True)
class Rule:
    bubbles: tuple
    neg: frozenset
    pos: frozenset
    vertices: frozenset

    @property
    def row(self):
        return self.neg | self.pos


def rule(P, bubbles):
    """Check the geometry without assuming that any path is enabled."""
    bubbles = tuple(bubbles)
    require(len(bubbles) == 2*P.t, "wrong width")
    edges = [set(), set()]
    vertices = set()
    for b in bubbles:
        check_header(P, b.header)
        paths = [b.path(z) for z in (0, 1)]
        nodes = [substrings(path, P.m) for path in paths]
        a, d = nodes[0][0], nodes[0][-1]
        require(nodes[1][0] == a and nodes[1][-1] == d, "endpoints")
        require(set(nodes[0]) & set(nodes[1]) == {a, d}, "extra intersection")
        block = set(nodes[0]) | set(nodes[1])
        require(vertices.isdisjoint(block), "overlapping bubbles")
        vertices.update(block)
        for side, path in enumerate(paths):
            require(set(path) <= set("0123456789"[:P.q]), "alphabet")
            require(len(set(nodes[side])) == len(nodes[side]), "repeated vertex")
            edges[side].update(substrings(path, P.L))
    require(edges[0].isdisjoint(edges[1]), "cancelled edges")
    return Rule(bubbles, *map(frozenset, edges), frozenset(vertices))


def reverse(b):
    return Bubble(b.A, b.V, b.B, b.U)


def oriented(P, groups):
    """Add the reverse orientation of each supplied rule."""
    return ([rule(P, group) for group in groups] +
            [rule(P, map(reverse, group)) for group in groups])


def close(P, x, rules, column):
    source_index(P, x)
    seen = set(substrings(x, P.L))
    live = [i for i, g in enumerate(rules)
            if not reduce(xor, map(column, g.row), 0)]
    strict = []
    while True:
        before = len(seen)
        for i in live:
            g = rules[i]
            if g.neg <= seen and not g.pos <= seen:
                strict.append(i)
                seen.update(g.pos)
        if len(seen) == before:
            break
    tail = [i for i in live if rules[i].neg <= seen and i not in strict]
    return frozenset(seen), tuple(strict), tuple(strict + tail)


def insert(basis, i, row):
    """Return a dependence on original indices, or None after inserting."""
    used = frozenset({i})
    while row:
        pivot = max(row)
        if pivot not in basis:
            basis[pivot] = row, used
            return None
        other, provenance = basis[pivot]
        row ^= other
        used ^= provenance
    return used


def solve(rules, order):
    basis = {}
    for i in order:
        relation = insert(basis, i, rules[i].row)
        if relation and len(relation) % 2:
            return None, relation
    # Largest-coordinate pivots leave every earlier free bit set to zero.
    ones = set()
    for pivot in sorted(basis):
        row, used = basis[pivot]
        if (len(ones & row) + len(used)) % 2:
            ones.add(pivot)
    return frozenset(ones), None


@dataclass(frozen=True)
class Witness:
    case: str
    indices: tuple
    trigger: int
    relation: frozenset
    suppliers: tuple
    adjacent: tuple
    components: int


def extract(P, x, rules, order, K):
    """Call only for an inconsistent fixed-point system."""
    source = set(substrings(x, P.L))
    basis, owners, blocks = {}, {}, []
    retained, distinct = [], set()
    for i in order:
        g = rules[i]
        if g.row in distinct:
            continue
        distinct.add(g.row)
        relation = insert(basis, i, g.row)
        if relation:
            case = "dependence"
            chosen = [b for b in blocks if not b.isdisjoint(relation)]
            require(len(relation) >= 3 and len(chosen) <= 2*P.t, "bad relation")
            suppliers = adjacent = ()
            break
        neighbours = [b for b in blocks
                      if any(not rules[j].vertices.isdisjoint(g.vertices) for j in b)]
        if 1 + sum(map(len, neighbours)) > K:
            case = "large"
            suppliers = tuple(
                owners[w] for bubble in g.bubbles
                for offset in bubble.header.windows(P.L)
                if (w := bubble.path(0)[offset:offset+P.L]) not in source)
            chosen = [b for b in neighbours if not b.isdisjoint(suppliers)]
            adjacent = tuple(tuple(sorted(b)) for b in neighbours)
            for b in neighbours:
                if 1 + sum(map(len, chosen)) > K:
                    break
                if b not in chosen:
                    chosen.append(b)
            retained.append(i)
            break
        blocks = [b for b in blocks if b not in neighbours]
        blocks.append({i}.union(*neighbours))
        retained.append(i)
        for edge in g.row:
            owners.setdefault(edge, i)
    else:
        raise ValueError("no stopping event")
    selected = set().union(*chosen)
    if case == "large":
        selected.add(i)
    indices = tuple(j for j in retained if j in selected)
    bubbles = [b for j in indices for b in rules[j].bubbles]
    c = len(components(len(bubbles), validate(P, x, bubbles)))
    R = len(indices)
    require(2 <= R <= 1+6*P.t*K, "rule bound")
    require(c <= (2*P.t-1)*R + int(R > K), "component bound")
    require(case != "large" or R > K, "small large block")
    return Witness(case, indices, i, relation or frozenset(), suppliers, adjacent, c)


def analyse(P, x, rules, column=lambda edge: 0, K=None):
    """The column callable returns an integer packing all H bits for a gram."""
    K = P.h if K is None else K
    require(1 <= K <= P.h, "invalid threshold")
    seen, strict, order = close(P, x, rules, column)
    ones, odd = solve(rules, order)
    witness = extract(P, x, rules, order, K) if odd else None
    return seen, strict, order, ones, odd, witness
