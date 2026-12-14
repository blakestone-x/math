"""Exhaust the relaxed no-full ledger in 3124; this is not geometric sampling."""
from collections import Counter
from itertools import product

assert __debug__, "Run with assertions enabled."


def words(k):
    # Each bit denotes presence, not multiplicity.  Intermediates in a
    # star are ignored, and a positive jump debit disables BOTH views.
    for bits in product((0, 1), repeat=3*k-1):
        yield bits[:k], bits[k:2*k], bits[2*k:]


def flip(row):
    return tuple(a[::-1] for a in row)


def view(row, side, occupied):
    """side is a global jump index. The local end always comes first."""
    s, u, l = row
    if s[0] and s[1]:
        return "Acut" if side == occupied else "Avac"
    if not u[0] and not l[0]:
        # If s[0] is used, T may be an intermediate true leaf of Z.
        if s[0] or (s[1] and not u[1]):
            return "C" if side == occupied else "V"
    return ""


def classify(t, v, occupied):
    beta = 1 + (v > 2)
    sizes = [t-2, 2] if v == 4 else [t-2]
    rows = [list(words(k)) for k in sizes]
    out = Counter()
    for blocks in product(*rows):
        for star in range(1+(v == 3)):
            j = star + sum(sum(s) for s, _, _ in blocks)
            cost = sum(sum(u)+sum(l) for _, u, l in blocks)
            for d in product((0, 1), repeat=2):
                if cost+sum(d) > j-beta:
                    continue
                label = ""
                for b, row in enumerate(blocks):
                    for h in (0, 1):
                        side = b ^ h
                        if not d[side]:
                            label = view(flip(row) if h else row, side, occupied)
                        if label:
                            break
                    if label:
                        break
                if label:
                    out[label] += 1
                    continue
                if t == 4:
                    # Equality forces BOTH actual vacancy scores to be zero.
                    assert v == 4 and occupied == -1 and d == (1, 1)
                    assert not cost and j == 4 and j-beta == sum(d)
                    out["E"] += 1
                elif t == 5:
                    assert d == (1, 1) and not cost
                    assert blocks[0][0] == (1, 1, 1)
                    out["R5"] += 1
                else:
                    assert t == 6 and occupied == -1
                    for s, u, l in (blocks[0], flip(blocks[0])):
                        # A marked equal pair fixes the common turn at tau.
                        # Turn three either is selected or propagates via
                        # the second clean marked switch in the same view.
                        if all(s[:2]) and not (u[0] or u[1] or l[0]):
                            if s[2] or not (u[2] or l[1]):
                                break
                    else:
                        raise AssertionError((blocks, d))
                    out["R6"] += 1
    return out


columns = "V C Avac Acut E R5 R6".split()
print("orders occupied masks", *columns)
for t, v in ((5, 2), (5, 3), (6, 2), (6, 3), (4, 4)):
    for o in ((-1, 0, 1) if t == 5 else (-1,)):
        c = classify(t, v, o)
        assert c and not set(c).difference(columns)
        print(f"{t}+{v}", {-1:"none", 0:"first", 1:"last"}[o],
              sum(c.values()), *(c[k] for k in columns))
