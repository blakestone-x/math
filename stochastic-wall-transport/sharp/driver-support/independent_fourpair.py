"""Independent census for the last ten-pair pattern (4,2,2,1,1)."""

from collections import defaultdict
from itertools import combinations, product
import independent_collision as core  # independent clean difference-set engine


def internally_active_four_supports(shell):
    """All four-line supports with a nonzero internal sum collision."""
    by_sum = defaultdict(set)
    for x, y in combinations(core.signed(core.V[shell]), 2):
        total = core.add(x, y)
        if total == (0, 0, 0):
            continue
        lines = frozenset((core.line(x), core.line(y)))
        if len(lines) == 2:
            by_sum[total].add(lines)
    out = set()
    union_sizes = defaultdict(int)
    for decompositions in by_sum.values():
        for first, second in combinations(decompositions, 2):
            union = first | second
            union_sizes[len(union)] += 1
            if len(union) == 4:
                out.add(tuple(sorted(union)))
    # A nonzero collision among at most three antipodal lines is impossible.
    assert not union_sizes.get(2) and not union_sizes.get(3), union_sizes
    return tuple(sorted(out))


FOUR = {t: internally_active_four_supports(t) for t in core.SHELLS}


def attach_frequencies(double_shell, double_index, single_shell):
    keys = core.TWO_DIFF[double_shell][double_index]
    return tuple(p for p in core.V[single_shell]
                 if core.doubled_key(p) in keys)


def support_two_domain(support, target_shell):
    out = set()
    for key in core.differences(support):
        out.update(core.INV[target_shell].get(key, ()))
    return out


def raw_role_census():
    """Necessary collisions except the square-complement condition."""
    rows = []
    for single_a, single_b in combinations(core.SHELLS, 2):
        for four_shell in core.SHELLS:
            if four_shell in (single_a, single_b):
                continue
            doubles = tuple(t for t in core.SHELLS
                            if t not in (single_a, single_b, four_shell))
            count = 0
            examples = []
            for four_support in FOUR[four_shell]:
                domains = {t: support_two_domain(four_support, t) for t in doubles}
                if any(not domain for domain in domains.values()):
                    continue
                for assigned in product((single_a, single_b), repeat=2):
                    for i in domains[doubles[0]]:
                        first_frequencies = attach_frequencies(
                            doubles[0], i, assigned[0])
                        if not first_frequencies:
                            continue
                        candidates = domains[doubles[1]] & set(core.neighbors(
                            doubles[0], i, doubles[1]))
                        for j in candidates:
                            second_frequencies = attach_frequencies(
                                doubles[1], j, assigned[1])
                            if not second_frequencies:
                                continue
                            count += 1
                            if len(examples) < 3:
                                examples.append((four_support, assigned, i, j,
                                                 first_frequencies,
                                                 second_frequencies))
            if count:
                rows.append((single_a, single_b, four_shell, doubles,
                             count, examples))
    return rows


def square_filtered_census():
    """Also require the four-pair support collision forced by square frames."""
    rows = []
    for single_a, single_b in combinations(core.SHELLS, 2):
        for four_shell in core.SHELLS:
            if four_shell in (single_a, single_b):
                continue
            doubles = tuple(t for t in core.SHELLS
                            if t not in (single_a, single_b, four_shell))
            count = 0
            examples = []
            for four_support in FOUR[four_shell]:
                four_differences = core.differences(four_support)
                domains = {t: support_two_domain(four_support, t) for t in doubles}
                if any(not domain for domain in domains.values()):
                    continue
                for assigned in product((single_a, single_b), repeat=2):
                    # If both doubles attach to one single, absence of a
                    # collision between K and the other single puts four
                    # pointwise orthonormal fields in its fixed 4-complement.
                    # If they attach differently, dim(span K)>=4 forces K
                    # to collide with at least one single plane.
                    if assigned == (single_a, single_a):
                        required = (single_b,)
                    elif assigned == (single_b, single_b):
                        required = (single_a,)
                    else:
                        required = (single_a, single_b)
                    if not any(any(core.doubled_key(p) in four_differences
                                   for p in core.V[s]) for s in required):
                        continue
                    for i in domains[doubles[0]]:
                        first_frequencies = attach_frequencies(
                            doubles[0], i, assigned[0])
                        if not first_frequencies:
                            continue
                        candidates = domains[doubles[1]] & set(core.neighbors(
                            doubles[0], i, doubles[1]))
                        for j in candidates:
                            second_frequencies = attach_frequencies(
                                doubles[1], j, assigned[1])
                            if not second_frequencies:
                                continue
                            count += 1
                            if len(examples) < 3:
                                examples.append((four_support, assigned, i, j,
                                                 first_frequencies,
                                                 second_frequencies))
            if count:
                rows.append((single_a, single_b, four_shell, doubles,
                             count, examples))
    return rows


def labeled_census():
    """Count actual choices of both single frequencies and all supports."""
    rows = []
    for single_a, single_b in combinations(core.SHELLS, 2):
        for four_shell in core.SHELLS:
            if four_shell in (single_a, single_b):
                continue
            doubles = tuple(t for t in core.SHELLS
                            if t not in (single_a, single_b, four_shell))
            count = 0
            for four_support in FOUR[four_shell]:
                four_differences = core.differences(four_support)
                domains = {t: support_two_domain(four_support, t) for t in doubles}
                if any(not domain for domain in domains.values()):
                    continue
                for assigned in product((single_a, single_b), repeat=2):
                    for i in domains[doubles[0]]:
                        first = attach_frequencies(doubles[0], i, assigned[0])
                        if not first:
                            continue
                        candidates = domains[doubles[1]] & set(core.neighbors(
                            doubles[0], i, doubles[1]))
                        for j in candidates:
                            second = attach_frequencies(doubles[1], j, assigned[1])
                            if not second:
                                continue
                            if assigned == (single_a, single_a):
                                common = set(first) & set(second)
                                for p in common:
                                    for q in core.V[single_b]:
                                        if (core.doubled_key(p) in four_differences
                                                or core.doubled_key(q) in four_differences):
                                            count += 1
                            elif assigned == (single_b, single_b):
                                common = set(first) & set(second)
                                for q in common:
                                    for p in core.V[single_a]:
                                        if (core.doubled_key(p) in four_differences
                                                or core.doubled_key(q) in four_differences):
                                            count += 1
                            else:
                                for first_frequency in first:
                                    for second_frequency in second:
                                        chosen = {assigned[0]: first_frequency,
                                                  assigned[1]: second_frequency}
                                        p, q = chosen[single_a], chosen[single_b]
                                        if (core.doubled_key(p) in four_differences
                                                or core.doubled_key(q) in four_differences):
                                            count += 1
            if count:
                rows.append((single_a, single_b, four_shell, doubles, count))
    return rows


def main():
    counts = {t: len(FOUR[t]) for t in core.SHELLS}
    assert counts == {32: 3, 33: 54, 441: 2013, 2466: 11409, 2467: 393}
    print("internally active four-supports", counts)
    raw = raw_role_census()
    assert [(row[0], row[1], row[2], row[3], row[4]) for row in raw] == [
        (32, 2467, 33, (441, 2466), 24),
        (32, 2467, 441, (33, 2466), 12),
        (32, 2467, 2466, (33, 441), 12),
    ]
    print("raw necessary-collision roles", len(raw))
    for row in raw:
        print(" ", row[:5], "examples", row[5])
    filtered = square_filtered_census()
    assert filtered == []
    print("square-filtered roles", len(filtered))
    for row in filtered:
        print(" ", row[:5], "examples", row[5])
    square_shells = (32, 33, 441, 2466)
    largest = max(square_shells)
    others = sum(square_shells) - largest
    assert largest == 2466 and others == 506 and largest > others
    print("energy polygon", largest, ">", others, "on", square_shells)
    labeled = labeled_census()
    assert labeled == [
        (32, 2467, 33, (441, 2466), 2016),
        (32, 2467, 441, (33, 2466), 1008),
        (32, 2467, 2466, (33, 441), 1008),
    ]
    print("fully labeled necessary configurations", labeled,
          "total", sum(row[-1] for row in labeled))


if __name__ == "__main__":
    main()
