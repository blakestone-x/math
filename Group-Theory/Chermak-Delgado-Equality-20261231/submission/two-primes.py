"""Three order-64 witnesses for the fixed-primes addendum.

Python 3, standard library only. Each row lists the images of 1,...,degree.
The input permutations were found using SmallGroups (64,160), (64,91)
and (64,254) in GAP. No group library or stored multiplication table is used.
"""
from collections import Counter

WITNESSES = {
    58: [
        (1,2,3,4,5,6,7,8,11,15,12,18,22,23,14,24,16,9,13,19,17,20,10,21),
        (2,4,7,6,3,1,8,5,10,12,17,14,21,9,22,13,18,24,15,16,20,23,19,11),
        (3,5,4,8,6,7,2,1,9,14,11,12,13,10,23,21,24,18,19,20,16,22,15,17),
    ],
    122: [
        (1,2,13,4,14,6,11,8,9,15,7,12,3,5,10,16),
        (2,5,11,8,10,9,4,13,14,1,12,16,7,15,6,3),
        (3,7,1,5,4,13,2,15,11,16,9,14,6,12,8,10),
    ],
    250: [
        (1,2,3,4,5,10,7,8,11,6,9,12),
        (1,4,3,2,5,9,7,12,6,11,10,8),
        (2,1,4,3,6,5,10,9,8,7,12,11),
        (3,2,1,4,5,11,7,12,10,9,6,8),
    ],
}


def closure(identity, generators, multiply):
    reached = {identity}
    queue = [identity]
    for x in queue:  # Iteration includes newly appended elements.
        for g in generators:
            y = multiply(x, g)
            if y not in reached:
                reached.add(y)
                queue.append(y)
    return frozenset(reached)


def compose(x, y):
    return tuple(x[i-1] for i in y)


def census(generators):
    one = tuple(range(1, len(generators[0])+1))
    if any(tuple(sorted(g)) != one for g in generators):
        raise ValueError("invalid permutation")
    group = sorted(closure(one, generators, compose))
    if len(group) != 64 or group[0] != one:
        raise ValueError("wrong group order or identity index")
    pos = {x: i for i, x in enumerate(group)}
    table = [[pos[compose(x, y)] for y in group] for x in group]
    el = range(len(group))
    if all(table[x][y] == table[y][x] for x in el for y in el):
        raise ValueError("abelian group")
    trivial = frozenset([0])
    seen = {trivial}
    todo = [(trivial, ())]
    scores = Counter()
    for subgroup, gens in todo:
        c = sum(all(table[x][y] == table[y][x] for y in subgroup) for x in el)
        scores[(len(subgroup), c)] += 1
        outside = set(el) - subgroup
        while outside:
            x = min(outside)
            # Every element of the right coset Hx generates the same extension.
            outside.difference_update(table[h][x] for h in subgroup)
            new_gens = gens + (x,)
            larger = closure(0, new_gens, lambda g, h: table[g][h])
            if larger not in seen:
                seen.add(larger)
                todo.append((larger, new_gens))
    return scores


if __name__ == "__main__":
    for k, rows in WITNESSES.items():
        pairs = census(rows)
        top = max(a*b for a, b in pairs)
        total = sum(pairs.values())
        good = sum(n for (a, b), n in pairs.items() if a*b == top)
        if total-good != k:
            raise ArithmeticError((k, total, good))
        print("deficit, order, total, max measure, maximizers")
        print(k, 64, total, top, good)
        print("((subgroup order, centralizer order), multiplicity)")
        print(sorted(pairs.items()))
