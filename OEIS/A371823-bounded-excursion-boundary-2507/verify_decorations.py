"""Fixed-cutoff finite diagnostic; Python 3.10+, standard library only."""
from collections import defaultdict, Counter
from itertools import permutations

T = 3


def strong(x, y, pos):
    # Directed graph: moving i alone crosses the old j.
    k = len(x)
    if k == 0 or k > T or any(v == w for v, w in zip(x, y, strict=True)):
        return False
    reach = [{i} for i in range(k)]
    for i, (v, w) in enumerate(zip(x, y, strict=True)):
        for j, b in enumerate(x):
            if (v - b) * (w - b) <= 0 or (pos[v] - pos[b]) * (pos[w] - pos[b]) <= 0:
                reach[i].add(j)
    for j in range(k):
        for i in range(k):
            if j in reach[i]:
                reach[i].update(reach[j])
    return all(len(B) == k for B in reach)


def audit(p):
    n = len(p)
    U = 1 << n
    bit = [1 << z for z in range(n)]
    pos = [p.index(z) for z in range(n)]
    pref = [sum(bit[z] for z in p[:i]) for i in range(n + 1)]
    V = [tuple(z for z in p if W & bit[z]) for W in range(U)]
    typ = [tuple((W & (bit[z] - 1)).bit_count() for z in V[W]) for W in range(U)]
    fibers = defaultdict(list)
    for W in range(U):
        fibers[typ[W]].append(W)

    # Host events from the two moving lists, with no fixed sites specified.
    events = {}
    for a, F in fibers.items():
        if 1 <= len(a) <= T:
            for X in F:
                for Y in F:
                    if not strong(V[X], V[Y], pos):
                        continue
                    span = sum(bit[z] for z in p if any(
                        (z - x) * (z - y) <= 0 or
                        (pos[z] - pos[x]) * (pos[z] - pos[y]) <= 0
                        for x, y in zip(V[X], V[Y], strict=True)))
                    events[X, Y] = span

    # Derive intrinsic decorations separately by all pairs of full submasks.
    decorations = [set() for _ in range(U)]
    alternate = defaultdict(list)
    for F in fibers.values():
        for A in F:
            for B in F:
                if A == B:
                    continue
                pairs = [(x, y) for x, y in zip(V[A], V[B], strict=True) if x != y]
                k = len(pairs)
                if k > T:
                    continue
                x = tuple(v for v, w in pairs)
                y = tuple(w for v, w in pairs)
                X, Y = sum(bit[v] for v in x), sum(bit[w] for w in y)
                alternate[A].append((k, B, X, Y))
                if strong(x, y, pos):
                    decorations[A | B].add((X, Y))
    for W in range(U):
        assert decorations[W] == {(X, Y) for (X, Y), S in events.items()
                                  if W & S == X | Y}
    for F in fibers.values():
        assert len({len(decorations[W]) for W in F}) == 1

    # Verify per-site loads, exact mean and the variance neighbor expansion.
    load = max((sum(bool(events[d] & bit[z]) for d in decorations[W])
                for W in range(U) for z in p), default=0)
    D = list(map(len, decorations))
    lam = sum(U >> S.bit_count() for S in events.values())
    assert sum(D) == lam
    cov = 0
    for (X, Y), S in events.items():
        for (X1, Y1), S1 in events.items():
            if not S & S1:
                continue
            joint = (0 if ((X | Y) ^ (X1 | Y1)) & S & S1
                     else U >> (S | S1).bit_count())
            cov += U * joint - (U >> S.bit_count()) * (U >> S1.bit_count())
    assert U * sum(b * b for b in D) - lam**2 == cov

    # The first moved source pins a positional ambiguity.
    charges = 0
    for F in fibers.values():
        W = F[0]
        for X, Y in decorations[W]:
            A = (W & ~Y) | X
            B = (W & ~X) | Y
            x, y = V[X][0], V[Y][0]
            g = pos[x] + int(pos[x] < pos[y])
            assert typ[A] == typ[B]
            assert (pref[g] & A).bit_count() != (pref[g] & B).bit_count()
            charges += 1

    # Every minimal alternative is strong. Recover every applicable pivot
    # from its decorated type, case, and insertion ranks or target index.
    out = Counter()
    decoded = {}
    for A, choices in alternate.items():
        k, B, X, Y = min(choices)
        W = A | B
        assert (X, Y) in decorations[W]
        pick = lambda Z: tuple(i for i, z in enumerate(V[W]) if bit[z] & Z)
        decoration = pick(X), pick(Y)
        for z in p:
            if A & bit[z] or len(fibers[typ[A | bit[z]]]) != 1:
                continue
            if W & bit[z]:
                assert Y & bit[z]
                case = 'target'
                slot = V[W].index(z)
            else:
                a = (pref[pos[z]] & W).bit_count()
                b = ((bit[z] - 1) & W).bit_count()
                slot = (z, a, b)
                order = list(sorted(V[W]))
                def blocked(q, r):
                    return any(min(q.index(v), q.index(w)) < r <= max(q.index(v), q.index(w))
                               for v, w in zip(V[X], V[Y], strict=True))
                if blocked(V[W], a):
                    case = 'pos'
                else:
                    assert blocked(order, b)
                    case = 'val'
            key = (typ[W], decoration, case, slot)
            assert key not in decoded or decoded[key] == (A, z)
            decoded[key] = (A, z)
            out[case] += 1
    return [1, U, len(events), lam, charges, load,
            out['target'], out['pos'], out['val']]


print("n hosts masks events decorated_masks charges peak_load target position value")
for n in range(1, 7):
    s = [0] * 9
    for p in permutations(range(n)):
        for i, x in enumerate(audit(p)):
            s[i] = max(s[i], x) if i == 5 else s[i] + x
    print(n, *s, flush=True)
