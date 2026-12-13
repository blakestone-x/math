"""Publication-candidate exact certificates for the five B=100 shells.

Clean specification: two selected signed supports A,B have a nontrivial
cross-sum collision iff their nonzero signed-difference sets intersect.
No half-axis classification is used. This file is the independently rebuilt
implementation frozen for internal review; it is not externally peer reviewed.
"""

from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, product
from math import isqrt
import random

SHELLS = (32, 33, 441, 2466, 2467)


def neg(v):
    return tuple(-x for x in v)


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def sub(a, b):
    return tuple(x - y for x, y in zip(a, b))


def line(v):
    v = tuple(v)
    return max(v, neg(v))


def shell_reps(t):
    out = []
    radius = isqrt(t)
    for x in range(-radius, radius + 1):
        for y in range(-radius, radius + 1):
            z2 = t - x * x - y * y
            if z2 < 0:
                continue
            z = isqrt(z2)
            if z * z != z2:
                continue
            for zz in ((0,) if z == 0 else (z, -z)):
                p = (x, y, zz)
                if p > neg(p):
                    out.append(p)
    return tuple(out)


V = {t: shell_reps(t) for t in SHELLS}


def signed(support):
    return tuple(support) + tuple(neg(p) for p in support)


@lru_cache(maxsize=None)
def differences(support):
    """Unoriented nonzero differences of the full signed support."""
    points = signed(support)
    return frozenset(line(sub(a, b)) for a in points for b in points if a != b)


def brute_sum_collision(support_a, support_b):
    counts = Counter(add(a, b) for a in signed(support_a)
                     for b in signed(support_b))
    return any(value > 1 for value in counts.values())


def collision(support_a, support_b):
    return bool(differences(support_a) & differences(support_b))


TWO = {t: tuple(combinations(V[t], 2)) for t in SHELLS}
TWO_INDEX = {t: {support: i for i, support in enumerate(TWO[t])}
             for t in SHELLS}
TWO_DIFF = {t: tuple(differences(support) for support in TWO[t])
            for t in SHELLS}
INV = {t: defaultdict(set) for t in SHELLS}
for t in SHELLS:
    for i, keys in enumerate(TWO_DIFF[t]):
        for key in keys:
            INV[t][key].add(i)


@lru_cache(maxsize=None)
def neighbors(shell_a, index_a, shell_b):
    out = set()
    for key in TWO_DIFF[shell_a][index_a]:
        out.update(INV[shell_b].get(key, ()))
    return frozenset(out)


ALL = {t: frozenset(range(len(TWO[t]))) for t in SHELLS}


def clique_count(domains):
    """Count one chosen two-support per shell, pairwise colliding."""
    order = sorted(domains, key=lambda t: len(domains[t]))
    total = 0
    example = None

    def visit(k, chosen, candidate):
        nonlocal total, example
        if k == len(order):
            total += 1
            if example is None:
                example = dict(chosen)
            return
        t = order[k]
        domain = domains[t]
        if t in candidate:
            domain = domain & candidate[t]
        for i in domain:
            narrowed = dict(candidate)
            for u in order[k + 1:]:
                new = neighbors(t, i, u)
                narrowed[u] = new if u not in narrowed else narrowed[u] & new
                if not domains[u] & narrowed[u]:
                    break
            else:
                chosen[t] = i
                visit(k + 1, chosen, narrowed)
                del chosen[t]

    visit(0, {}, {})
    return total, example


def doubled_key(p):
    return line(tuple(2 * x for x in p))


def attached_two_domain(single_frequency, target_shell):
    return frozenset(INV[target_shell].get(doubled_key(single_frequency), ()))


def four_double_certificate(single_shell):
    """Four colliding double supports with at least one attachment."""
    double_shells = tuple(t for t in SHELLS if t != single_shell)
    total = 0
    statuses = 0
    example = None
    for q in V[single_shell]:
        attached = {t: attached_two_domain(q, t) for t in double_shells}
        for bits in product((0, 1), repeat=4):
            if not any(bits):
                continue
            domains = {}
            feasible = True
            for bit, t in zip(bits, double_shells):
                domains[t] = attached[t] if bit else ALL[t] - attached[t]
                if not domains[t]:
                    feasible = False
                    break
            if not feasible:
                continue
            count, local = clique_count(domains)
            if count:
                statuses += 1
                total += count
                if example is None:
                    example = (q, bits, local)
    return total, statuses, example


def dual_triples(single_a, p, single_b, q, triple_shell):
    """Three-line supports whose difference set contains 2p and 2q."""
    left = INV[triple_shell].get(doubled_key(p), ())
    right = INV[triple_shell].get(doubled_key(q), ())
    out = set()
    for i in left:
        for j in right:
            union = set(TWO[triple_shell][i]) | set(TWO[triple_shell][j])
            if len(union) == 3:
                support = tuple(sorted(union))
                assert doubled_key(p) in differences(support)
                assert doubled_key(q) in differences(support)
                out.add(support)
    return out


def all_dual_configurations(single_a, single_b, triple_shell):
    out = set()
    for p in V[single_a]:
        for q in V[single_b]:
            for support in dual_triples(single_a, p, single_b, q, triple_shell):
                out.add((p, q, support))
    return out


def support_two_domain(support, target_shell):
    out = set()
    for key in differences(support):
        out.update(INV[target_shell].get(key, ()))
    return frozenset(out)


def nine_32211_certificate():
    """All actual attachment assignments for (3,2,2,1,1)."""
    rows = []
    for single_a, single_b in combinations(SHELLS, 2):
        for triple_shell in SHELLS:
            if triple_shell in (single_a, single_b):
                continue
            configs = all_dual_configurations(single_a, single_b, triple_shell)
            if not configs:
                continue
            doubles = tuple(t for t in SHELLS
                            if t not in (single_a, single_b, triple_shell))
            for assignment in product((0, 1), repeat=2):
                count = 0
                for p, q, triple_support in configs:
                    singles = (p, q)
                    domains = {}
                    for which, shell in zip(assignment, doubles):
                        domain = attached_two_domain(singles[which], shell)
                        domain = domain & support_two_domain(triple_support, shell)
                        domains[shell] = domain
                    if all(domains.values()):
                        local, _ = clique_count(domains)
                        count += local
                rows.append((single_a, single_b, triple_shell,
                             doubles, assignment, len(configs), count))
    return rows


def single_triples(single_frequency, triple_shell):
    """All three-line supports colliding with a selected single line."""
    out = set()
    for i in INV[triple_shell].get(doubled_key(single_frequency), ()):
        base = set(TWO[triple_shell][i])
        for r in V[triple_shell]:
            if r not in base:
                out.add(tuple(sorted(base | {r})))
    return out


def ten_32221_certificate():
    rows = []
    for single_shell in SHELLS:
        for triple_shell in SHELLS:
            if single_shell == triple_shell:
                continue
            doubles = tuple(t for t in SHELLS
                            if t not in (single_shell, triple_shell))
            candidates = 0
            survivors = 0
            for q in V[single_shell]:
                for triple_support in single_triples(q, triple_shell):
                    candidates += 1
                    domains = {t: support_two_domain(triple_support, t)
                               for t in doubles}
                    if all(domains.values()):
                        local, _ = clique_count(domains)
                        survivors += local
            if candidates:
                rows.append((single_shell, triple_shell, doubles,
                             candidates, survivors))
    return rows


def validate_difference_specification():
    """Deterministic independent brute checks of the clean specification."""
    rng = random.Random(20261213)
    for _ in range(20000):
        a, b = rng.sample(SHELLS, 2)
        support_a = rng.choice(TWO[a])
        support_b = rng.choice(TWO[b])
        assert collision(support_a, support_b) == brute_sum_collision(
            support_a, support_b)


def main():
    validate_difference_specification()
    print("antipodal pairs", {t: len(V[t]) for t in SHELLS})
    print("two-supports", {t: len(TWO[t]) for t in SHELLS})

    four = []
    for single in SHELLS:
        count, statuses, example = four_double_certificate(single)
        assert count == statuses == 0 and example is None
        four.append(count)
    print("(2,2,2,2,1) four-cliques", four)

    five, example = clique_count(ALL)
    assert five == 0 and example is None
    print("(2,2,2,2,2) five-cliques", five)

    nine_rows = nine_32211_certificate()
    assert [row[5] for row in nine_rows] == [24] * 4 + [48] * 8
    assert all(row[-1] == 0 for row in nine_rows)
    print("(3,2,2,1,1) assignment rows", len(nine_rows),
          "survivors", sum(row[-1] for row in nine_rows))

    ten_rows = ten_32221_certificate()
    expected = [132, 1596, 4296, 17184, 32220, 2952, 984]
    assert [row[-2] for row in ten_rows] == expected
    assert all(row[-1] == 0 for row in ten_rows)
    print("(3,2,2,2,1) candidate counts", expected,
          "survivors", sum(row[-1] for row in ten_rows))

    dual_shells = defaultdict(list)
    for a, b in combinations(SHELLS, 2):
        for k in SHELLS:
            if k in (a, b):
                continue
            count = len(all_dual_configurations(a, b, k))
            if count:
                dual_shells[a, b].append((k, count))
    expected_dual = {
        (32, 441): [(2466, 24)],
        (33, 441): [(2466, 48)],
        (441, 2466): [(2467, 48)],
    }
    assert dict(dual_shells) == expected_dual
    print("dual-triple shell table", dict(dual_shells))
    print("(3,3,2,1,1) impossible: no single pair has two triple shells")


if __name__ == "__main__":
    main()
