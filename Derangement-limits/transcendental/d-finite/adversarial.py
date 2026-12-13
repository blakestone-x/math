"""Test the rank, decoration, order and path-splitting claims independently."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import product
from check import (L, R, C, B, T, b, t, PLAIN, NAME, BASE, BEFORE, AFTER, dfas,
                   marks, transfer)

if not __debug__:
    raise SystemExit("Enable assertions.")


def decode(w):
    """Actual position and value ranks, computed without the increment tables."""
    ix = range(len(w))
    x = [j for group in ({L}, {B, C, T}, {R}) for j in ix if w[j] in group]
    y = ([i for i in ix if w[i] == B] +
         [i for i in reversed(ix) if w[i] in {L, R, C}] +
         [i for i in ix if w[i] == T])
    return tuple(1+y.index(i) for i in x), tuple(x.index(i)-y.index(i) for i in ix)


def accepted(dfa, w):
    q = 0
    for a in w:
        q = dfa[0][q][a]
        if q == -1:
            return False
    return bool(dfa[1][q])


def all_grids(n):
    for w in product(PLAIN, repeat=n):
        if not any(u in (B, T) and v in (L, R) for u, v in zip(w, w[1:])):
            yield w


def decorated(w, delta):
    return tuple((b if a == B else t) if a in (B, T) and delta[i] == 0 else a
                 for i, a in enumerate(w))


def cuts(w):
    return tuple(w.count(a) for a in (L, R, B, T))


def short(w):
    return "".join(NAME[a] for a in w)


def test_words(all_dfas, limit):
    plain, strict, full = all_dfas
    blocks = {marks(i): transfer(full, marks(i), limit) for i in range(8)}
    wrong = {}
    total, decors, split_checks, ranks = 0, 0, 0, 0
    print("n griddings canonical derangements")
    for n in range(limit+1):
        candidates, best = [], {}
        for w in all_grids(n):
            p, d = decode(w)
            candidates.append((w, p, d))
            if p not in best or cuts(w) > cuts(best[p]):
                best[p] = w
            elif w != best[p]:
                assert cuts(w) != cuts(best[p])
        assert len(candidates) == (4**(n+1)-1)//3
        total += len(candidates)
        expected = {s: Counter() for s in blocks}
        for w, p, d in candidates:
            canon = w == best[p]
            assert accepted(plain, w) == canon
            unique = decorated(w, d)
            variants = [(B, b) if a == B else (T, t) if a == T else (a,) for a in w]
            for variant in product(*variants):
                decors += 1
                assert accepted(full, variant) == (canon and variant == unique)
            assert accepted(strict, w) == (canon and unique == w)
            for i, a in enumerate(w):
                if a in (L, R, C):
                    inc = sum(BEFORE[a][v] for v in w[:i]) + sum(AFTER[a][v] for v in w[i+1:])
                    ranks += 1
                    assert inc == d[i]
            for i, j in ((i, j) for i in range(n) for j in range(i+1, n)):
                if (w[i], w[j]) not in ((R, C), (C, L)):
                    continue
                prefix = {R} if w[i] == R else {B, C, T}
                suffix = {B, C, T} if w[i] == R else {L}
                diff = (sum(a in prefix for a in w[:i]) +
                        sum(a in suffix for a in w[j+1:]) -
                        sum(a in (L, R, C) for a in w[i+1:j]))
                assert diff == d[i]-d[j]
                split_checks += 1
            fixed = tuple(a for a, v in zip(w, d) if not v and a in (L, R, C))
            assert fixed == tuple(a for a in (R, C, L) if a in fixed)
            if not canon:
                continue
            vert = unique.count(b)+unique.count(t)
            for s in expected:
                if set(s) <= set(fixed):
                    expected[s][vert] += 1
            # Plausible simplifications to disprove. Each witness is canonical.
            if vert and not fixed:
                wrong.setdefault("ignore vertical fixed points", short(unique))
            if vert > 1 and (unique.count(b) > 1 or unique.count(t) > 1):
                wrong.setdefault("count each vertical run only once", short(unique))
            if vert and unique[0] != b and unique[-1] != t:
                wrong.setdefault("use the whole word for endpoint tests", short(unique))
            v = tuple(a for a in w if a in (C, B, T))
            if v and (v[0] == B or v[-1] == T) and not vert and not fixed:
                wrong.setdefault("ignore L and R in endpoint tests", short(unique))
            if fixed == (R, C, L):
                wrong.setdefault("omit the triple term", short(unique))
        for s, rows in blocks.items():
            assert rows[n] == expected[s]
        print(n, len(candidates), len(best),
              sum(all(i != v for i, v in enumerate(p, 1)) for p in best))
    print("tests on griddings, decorations, individual ranks, split pairs",
          total, decors, ranks, split_checks)
    for reason, witness in sorted(wrong.items()):
        print("rejected:", reason, "|", witness)
    assert len(wrong) == 5


def split_counts(full, selected, limit):
    """Convolve inside and outside paths by common active count.

    This code never uses the rank-increment tables. The residual ranks are
    accumulated from the definition of the two coordinate orders. We cut
    immediately AFTER the first mark and immediately BEFORE the second mark.
    """
    table, accept = full
    first, second, *rest = selected
    pre = {R} if first == R else {B, C, T}
    post = {B, C, T} if first == R else {L}
    remaining = (second, *rest)
    # The independently specified pair orders assign a rank contribution to
    # any letter before/after a retained marked cell.
    def weight(a, phase, take):
        w = BASE[a]
        ans = []
        for j, target in enumerate(remaining, 1):
            if take and j == phase:
                ans.append(0)
            else:
                pair = (w, target) if phase <= j else (target, w)
                ans.append(decode(pair)[1][int(phase <= j)])
        return (1, int(a in (b, t)), *ans)

    def plus(x, y):
        return tuple(i+j for i, j in zip(x, y))

    zero = (0,) * (2+len(remaining))

    @lru_cache(None)
    def suffix(q, phase, active, steps):
        # Count all accepting suffixes using exactly 'active' post letters.
        output = Counter()
        if active == 0 and phase == len(selected) and accept[q]:
            output[zero] += 1
        if steps > 0:
            for a, r in enumerate(table[q]):
                if r < 0:
                    continue
                used = int(BASE[a] in post)
                if used > active:
                    continue
                take = phase < len(selected) and BASE[a] == selected[phase]
                for mark in range(1+int(take)):
                    w = weight(a, phase, mark)
                    for tail, count in suffix(r, phase+mark, active-used, steps-1).items():
                        output[plus(w, tail)] += count
        return output

    def walks(q, phase, allowed, steps):
        values = {(q, 0, zero): 1}
        for n in range(steps+1):
            yield from values.items()
            if n == steps:
                return
            nxt = defaultdict(int)
            for (i, h, val), count in values.items():
                for a, r in enumerate(table[i]):
                    if r >= 0:
                        nxt[r, h+int(BASE[a] in allowed), plus(val, weight(a, phase, False))] += count
            values = nxt

    results = [Counter() for _ in range(limit+1)]
    for (p, active, before), m in walks(0, 0, pre, limit-2):
        q = table[p][first]
        if q < 0:
            continue
        left = plus(before, weight(first, 0, True))
        for (r, inside, mid), count in walks(q, 1, {L, R, C}, limit-1-left[0]):
            u = table[r][second]
            if u < 0 or inside < active:
                continue
            value = plus(plus(left, mid), weight(second, 1, True))
            for right, k in suffix(u, 2, inside-active, limit-value[0]).items():
                n, f, *delta = plus(value, right)
                if not any(delta):
                    results[n][f] += m*count*k
    return results


if __name__ == "__main__":
    machines = dfas()
    test_words(machines, 7)
    for s in ((R, C), (C, L), (R, C, L)):
        joined = split_counts(machines[-1], s, 9)
        assert joined == transfer(machines[-1], s, 9)
        print("synchronized paths", short(s), "totals through 9", *(sum(z.values()) for z in joined))
