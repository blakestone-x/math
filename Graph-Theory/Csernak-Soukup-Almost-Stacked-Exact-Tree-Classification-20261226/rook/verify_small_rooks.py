#!/usr/bin/env python3
"""Generate and independently check path certificates for rook graphs of side 3 to 5.

Run with no arguments to construct and verify. Optionally use --save FILE to
export the certificates, then --check FILE to skip all search and replay them.
Uses only the Python standard library. See small-rooks.md for the proof.
"""

import argparse
from collections import Counter
from functools import lru_cache
from itertools import combinations_with_replacement, permutations
import json
from math import factorial, prod
from pathlib import Path

SIDES = (3, 4, 5)


def require(condition, message):
    if not condition:
        raise ValueError(message)


# Verification. This part uses lists of cell numbers and direct coordinates.
# None of the functions for finding representatives or paths are needed here.

def check_paths(k, cells, groups):
    """A group lists alternative paths through the same part of S."""
    n = k * k
    require(all(type(x) is int and 0 <= x < n for x in cells), "invalid cell")
    require(len(set(cells)) == len(cells), "duplicate cell")
    z = n - len(cells)
    require(z % 2 == 1, "wrong parity")
    pairs = (z + 1) // 2
    require(len(groups) <= pairs, "insufficient pair budget")

    def adjacent(x, y):
        return x != y and (x // k == y // k or x % k == y % k)

    remaining = set(cells)
    for j, paths in enumerate(groups):
        require(paths and paths[0], "empty group")
        part = set(paths[0])
        require(part <= remaining, "overlap or unknown cell")
        remaining -= part
        for path in paths:
            require(all(type(x) is int for x in path), "invalid path entry")
            require(len(path) == len(part) and set(path) == part, "wrong path support")
            require(all(adjacent(x, y) for x, y in zip(path, path[1:])), "invalid step")
        starts = [path[0] for path in paths]
        q = pairs - j
        if q == 1:
            require(all(any(adjacent(x, y) for x in starts) for y in range(n)),
                    "a lone pair might be stranded")
        else:
            rows = {x // k for x in starts}
            columns = {x % k for x in starts}
            require(max(len(rows), len(columns)) > k - q, "insufficient choice of starts")
    require(not remaining, "uncovered cell")
    return pairs


def check_coverage(k, records):
    """Count disjoint relabelings of checked boards, accounting for repeated rows."""
    covered = set()
    boards = paths = 0
    for cells, groups in records:
        check_paths(k, cells, groups)
        paths += sum(map(len, groups))
        # Construct the zero-one matrix independently of the bit-mask search.
        rows = [[int(k * i + j in cells) for j in range(k)] for i in range(k)]
        # Sorting the rows identifies precisely the row-permutation classes.
        signatures = {tuple(sorted(tuple(row[j] for j in perm) for row in rows))
                      for perm in permutations(range(k))}
        require(covered.isdisjoint(signatures), "overlapping orbits")
        covered.update(signatures)
        for signature in signatures:
            multiplicities = Counter(signature).values()
            boards += factorial(k) // prod(factorial(m) for m in multiplicities)
    # Exactly half of all subsets of the square have an odd complement.
    require(boards == 2 ** (k * k - 1), "incomplete orbit coverage")
    print(f"k={k}  orbits={len(records)}  row_classes={len(covered)}  "
          f"boards={boards}  paths={paths}")


# Certificate generation. The search is heuristic. Failure to find a witness
# raises an error and can never certify a case.

def bits(mask):
    while mask:
        low = mask & -mask
        mask ^= low
        yield low.bit_length() - 1


def representatives(k):
    tables = [[sum(1 << perm[j] for j in bits(row)) for row in range(1 << k)]
              for perm in permutations(range(k))]
    seen = set()
    for rows in combinations_with_replacement(range(1 << k), k):
        if rows in seen:
            continue
        board = sum(row << (k * i) for i, row in enumerate(rows))
        if (k * k - board.bit_count()) % 2 == 0:
            continue
        for table in tables:
            seen.add(tuple(sorted(table[row] for row in rows)))
        yield board


class Search:
    def __init__(self, k):
        self.k = k
        self.full = (1 << (k * k)) - 1
        self.rows = [((1 << k) - 1) << (k * i) for i in range(k)]
        self.cols = [sum(1 << (k * i + j) for i in range(k)) for j in range(k)]
        self.adj = [(self.rows[x // k] | self.cols[x % k]) ^ (1 << x)
                    for x in range(k * k)]

    def components(self, board):
        while board:
            frontier = component = board & -board
            board ^= frontier
            while frontier:
                neighbors = 0
                for i in bits(frontier):
                    neighbors |= self.adj[i]
                frontier = board & neighbors
                component |= frontier
                board ^= frontier
            yield component

    def alternatives(self, part, q):
        """Try Hamiltonian paths with enough different starting cells."""
        @lru_cache(maxsize=None)
        def extend(start, left):
            if not left:
                return [start]
            if extend.cache_info().currsize > 100 or next(self.components(left)) != left:
                return None
            choices = bits(self.adj[start] & left)
            for x in sorted(choices, key=lambda i: (self.adj[i] & left).bit_count()):
                tail = extend(x, left ^ (1 << x))
                if tail:
                    return [start] + tail
            return None

        paths = []
        rows, cols = set(), set()
        adjacent = 0
        for x in sorted(bits(part), key=lambda i: (self.adj[i] & part).bit_count()):
            i, j = divmod(x, self.k)
            if q >= 2 and i in rows and j in cols:
                continue
            path = extend(x, part ^ (1 << x))
            if path:
                paths.append(path)
                rows.add(i)
                cols.add(j)
                adjacent |= self.adj[x]
                if q == 1 and adjacent == self.full:
                    return paths
                if q >= 2 and max(len(rows), len(cols)) > self.k - q:
                    return paths
        return None

    def partitions(self, board):
        yield from permutations(self.components(board))
        for lines in (self.rows, self.cols):
            yield sorted((x & board for x in lines if x & board), key=int.bit_count)
        for line in self.rows + self.cols:
            if 0 < board & line < board:
                yield [board & line, board & ~line]

    def solve(self, board):
        pairs = (self.k * self.k - board.bit_count() + 1) // 2
        for parts in self.partitions(board):
            if len(parts) > pairs:
                continue
            groups = []
            for j, part in enumerate(parts):
                paths = self.alternatives(part, pairs - j)
                if not paths:
                    break
                groups.append(paths)
            else:
                return [list(bits(board)), groups]
        raise RuntimeError(f"no certificate found for k={self.k}, mask={board}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--save", type=Path)
    mode.add_argument("--check", type=Path)
    args = parser.parse_args()
    if args.check:
        data = json.loads(args.check.read_text(encoding="utf-8"))
    else:
        data = {}
        for k in SIDES:
            search = Search(k)
            data[str(k)] = [search.solve(board) for board in representatives(k)]
    for k in SIDES:
        check_coverage(k, data[str(k)])
    if args.save:
        args.save.write_text(json.dumps(data, separators=(",", ":")) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
