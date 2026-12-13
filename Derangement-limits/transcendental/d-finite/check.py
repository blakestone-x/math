"""Construct the finite weighted transfers and extract their diagonals.

Python >=3.10, standard library. Use --tables to print the complete base DFAs.
The proof does not require a state count or any computed coefficient.
"""
from collections import Counter, defaultdict
from itertools import product
from math import comb
from pathlib import Path
import sys

if not __debug__:
    raise SystemExit("Assertions must be enabled.")

L, R, C, B, T, b, t = LETTERS = range(7)
PLAIN = LETTERS[:5]
NAME = "LRCBTbt"
BASE = (L, R, C, B, T, B, T)
COLUMN = (0, 2, 1, 1, 1)
ROW = (1, 1, 1, 0, 2)

# Contributions to position minus value of the eventual marked point.
# Rows L,R,C; columns L,R,C,B,T. The mark itself contributes zero.
BEFORE = ((1, 0, 0, -1, 0), (1, 1, 1, 0, 1), (1, 0, 1, 0, 1))
AFTER = ((-1, -1, -1, -1, 0), (0, -1, 0, 0, 1), (0, -1, -1, -1, 0))


def compatible(first, second, c, d):
    """Earlier and later source letters are reassigned to c and d."""
    left = COLUMN[first] <= COLUMN[second]
    below = ROW[first] < ROW[second] or ROW[first] == ROW[second] != 1
    if COLUMN[c] != COLUMN[d] and left != (COLUMN[c] < COLUMN[d]):
        return False
    if ROW[c] != ROW[d] and below != (ROW[c] < ROW[d]):
        return False
    if c == d:
        return (left == below) == (c in (B, T))
    return True


def reachable(initial, symbols, step, final):
    """Breadth-first deterministic construction, including a rejecting sink."""
    states, index = [initial], {initial: 0}
    table, accept = [], []
    for q in states:
        accept.append(int(q is not None and final(q)))
        row = []
        for a in symbols:
            r = step(q, a) if q is not None else None
            if r not in index:
                index[r] = len(states)
                states.append(r)
            row.append(index[r])
        table.append(row)
    return table, accept


def canonical():
    """Track all feasible alternative cuts, as in the preceding manuscript."""
    pairs = tuple(product(PLAIN, repeat=2))
    priority = (L, R, B, T)
    allow, scores = {}, {}
    for a, c in pairs:
        allow[a, c] = sum(1 << j for j, (u, v) in enumerate(pairs)
                          if compatible(a, u, c, v))
        scores[a, c] = next(((4-i) * (1 if c == h else -1)
                              for i, h in enumerate(priority)
                              if (a == h) != (c == h)), 0)

    def step(q, a):
        vertical, options = q
        if vertical and a in (L, R):
            return None
        out = set()
        for mask, old in options:
            for c in PLAIN:
                if (mask >> (5*a+c)) & 1:
                    change = scores[a, c]
                    assert not old or old != -change
                    out.add((mask & allow[a, c], max(old, change, key=abs)))
        return a in (B, T), frozenset(out)

    return reachable((False, frozenset({((1 << 25)-1, 0)})), PLAIN,
                     step, lambda q: all(v <= 0 for _, v in q[1]))


def minimize(table, accept):
    """Refine right-language classes and delete the dead class."""
    colors = accept
    while True:
        labels, idx = {}, []
        for i, row in enumerate(table):
            signature = (colors[i], *(colors[j] for j in row))
            idx.append(labels.setdefault(signature, len(labels)))
        if len(labels) == len(set(colors)):
            break
        colors = idx
    reps = [idx.index(k) for k in range(len(labels))]
    dead, = [k for k, r in enumerate(reps) if not accept[r]
             and all(idx[j] == k for j in table[r])]
    keep = [r for k, r in enumerate(reps) if k != dead]
    num = {idx[r]: i for i, r in enumerate(keep)}
    assert keep[0] == 0
    return ([tuple(num.get(idx[j], -1) for j in table[r]) for r in keep],
            [accept[r] for r in keep])


def vertical(dfa, symbols):
    """Exactly the B,T points that are fixed must be in lowercase."""
    table, accept = dfa

    def step(q, a):
        i, left, right, first, last = q
        i = table[i][BASE[a]]
        if i < 0:
            return None
        if a in (C, B, T, b, t):
            if (a == b and last not in (-1, b)) or (last == b and a == B):
                return None
            if (last == t and a != t) or (a == t and last == T):
                return None
            if first == -1:
                first = a
            last = a
        return (i, left or a == L, right or a == R, first, last)

    def final(q):
        i, left, right, first, last = q
        return accept[i] and first != (b if left else B) and last != (t if right else T)

    return minimize(*reachable((0, False, False, -1, -1), symbols, step, final))


def dfas():
    raw = canonical()
    assert (len(raw[0]), sum(raw[1])) == (2622, 214)
    plain = minimize(*raw)
    no_vertical = vertical(plain, PLAIN)
    decorated = vertical(plain, LETTERS)
    all_dfas = (plain, no_vertical, decorated)
    assert [(len(m), sum(a)) for m, a in all_dfas] == [(57, 9), (59, 8), (102, 14)]
    return all_dfas


def tables_text(all_dfas):
    out = ["Initial state 0. Missing transitions (-1) reject."]
    for title, (table, accept) in zip(("canonical", "no vertical fixes", "decorated"),
                                      all_dfas):
        out.extend(("", title, "state final " + " ".join(NAME[:len(table[0])])))
        out.extend(" ".join(map(str, (i, accept[i], *row)))
                   for i, row in enumerate(table))
    return "\n".join(out) + "\n"


def marks(mask):
    return tuple(h for h in (R, C, L) if mask & (1 << h))


def edges(table, selected):
    """Each edge stores destination, displacement increments and s-degree.

    Phase k means that precisely selected[:k] have been marked. An edge with
    increments d has weight x * s**degree * product(y[j]**(1+d[j])).
    """
    adj = {}
    for q, row in enumerate(table):
        for k in range(len(selected)+1):
            adj[q, k] = out = []
            for a, to in enumerate(row):
                if to < 0:
                    continue
                plain = BASE[a]
                d = tuple((AFTER if i < k else BEFORE)[c][plain]
                          for i, c in enumerate(selected))
                out.append(((to, k), d, int(a in (b, t))))
                if k < len(selected) and selected[k] == plain:
                    out.append(((to, k+1), d[:k]+(0,)+d[k+1:], 0))
    return adj


def transfer(dfa, selected, bound):
    """Diagonal by sparse multiplication, subtracting the length on each axis."""
    table, accept = dfa
    adj = edges(table, selected)
    # Balanced digits in [-bound, bound], so the packing is injective.
    radix = 2*bound+1
    places = tuple(radix**j for j in range(len(selected)))
    zero = bound*sum(places)
    packed = {k: [(dest, sum(p*x for p, x in zip(places, d)), inc)
                  for dest, d, inc in row] for k, row in adj.items()}
    pop = {(0, 0): {(zero, 0): 1}}
    counts = []
    for n in range(bound+1):
        row = Counter()
        for (q, k), dist in pop.items():
            if accept[q] and k == len(selected):
                for f in range(n+1):
                    row[f] += dist.get((zero, f), 0)
        counts.append(row)
        if n == bound:
            break
        nxt = defaultdict(lambda: defaultdict(int))
        for key, dist in pop.items():
            for dest, delta, inc in packed[key]:
                output = nxt[dest]
                for (code, f), v in dist.items():
                    output[code+delta, f+inc] += v
        pop = nxt
        remaining = bound-n-1
        if remaining < n+1 and places:
            # Each remaining letter can correct at most one unit per axis.
            for key, dist in pop.items():
                pop[key] = {k: v for k, v in dist.items()
                            if all(abs((k[0]//p) % radix - bound) <= remaining
                                   for p in places)}
    return counts


def assemble(blocks, bound):
    coeff = [Counter() for _ in range(bound+1)]
    for selected, rows in blocks.items():
        k = len(selected)
        for n, row in enumerate(rows):
            for v, w in row.items():
                if w:
                    for i in range(k+1):
                        coeff[n][v+i] += comb(k, i)*(-1)**(k-i)*w
    return coeff


def main():
    all_dfas = dfas()
    if sys.argv[1:] == ["--tables"]:
        print(tables_text(all_dfas), end="")
        return
    if sys.argv[1:]:
        raise SystemExit("Usage: python3 check.py [--tables]")
    here = Path(__file__).resolve().parent
    assert tables_text(all_dfas) == (here/"automata.txt").read_text()
    print("DFA states and accepting counts", [(len(m), sum(a)) for m, a in all_dfas])
    _, strict, decorated = all_dfas
    bound = 16
    blocks = {}
    print("marks decorated_states edges strict_states edges n=13_without_vertical_fixes")
    for mask in range(8):
        selected = marks(mask)
        row = blocks[selected] = transfer(decorated, selected, bound)
        strict_row = transfer(strict, selected, 13)
        assert all(row[i][0] == strict_row[i][0] for i in range(14))
        assert not ({L, R} <= set(selected)) or all(
            not any(v for j, v in r.items() if j) for r in row)
        sizes = []
        for dfa in (decorated, strict):
            graph = edges(dfa[0], selected)
            sizes.extend([len(graph), sum(map(len, graph.values()))])
        print("".join(NAME[j] for j in selected) or "-", *sizes, row[13][0])
    coeff = assemble(blocks, bound)
    print("n total counts by number of fixed points (0 through n)")
    rows = []
    for n, row in enumerate(coeff):
        assert min(row.values()) >= 0 and max(row) <= n
        line = [n, sum(row.values()), *(row[i] for i in range(n+1))]
        print(*line)
        rows.append(line)
    previous = here.parent/"avoidance.txt"
    if not previous.is_file():  # Also allow a sibling project directory.
        previous = here.parent/"transcendental"/"avoidance.txt"
    if not previous.is_file():
        previous = here/"reference.txt"
    reference = [list(map(int, s.split())) for s in previous.read_text().splitlines()
                 if s and s[0].isdigit()]
    assert len(reference) == 14 and reference == rows[:14]
    print("Every fixed-point count agrees with the independent avoidance census through 13.")


if __name__ == "__main__":
    main()
