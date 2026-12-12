"""Exhaust the necessary incidence constraints for eight labeled edges."""
from itertools import combinations

V = frozenset(range(8))


def choose(S, k):
    return [frozenset(x) for x in combinations(sorted(S), k)]


pairs, triples, quartets = [choose(V, i) for i in (2, 3, 4)]
# A pair variable means dimension two. A quartet variable means nonempty.
bit = {S: 1 << i for i, S in enumerate(pairs + quartets)}
variables = sum(bit.values())
complements = [(bit[F], bit[V-F]) for F in quartets if 0 in F]
bounds = [(bit[F], sum(bit[e] for e in choose(F, 2))) for F in quartets]
extensions = [(sum(bit[e] for e in choose(T, 2)),
               sum(bit[F] for F in quartets if T <= F)) for T in triples]


def solve(yes, no):
    # Unit implications for the three rules in the text. A conflict closes
    # the branch. Otherwise recurse on both values of one unassigned bit.
    while True:
        if yes & no:
            return 1
        before = yes, no
        for f, g in complements:
            if f & yes:
                no |= g
            if g & yes:
                no |= f
        for f, edges in bounds:
            excluded = (edges & no).bit_count()
            if excluded >= 4:
                yes |= f
            if excluded == 3 and f & no:
                yes |= edges & ~no
        for edges, four in extensions:
            count = (four & yes).bit_count()
            if count > 1 or four & no == four:
                no |= edges
            if edges & yes:
                if count == 1:
                    no |= four & ~yes
                elif (four & no).bit_count() == 4:
                    yes |= four & ~no
        if before == (yes, no):
            break

    free = variables & ~(yes | no)
    if not free:
        raise ValueError(("surviving assignment", yes, no))
    # Prefer a short list of still possible extensions of a triple.
    choices = min((four & ~no for edges, four in extensions
                   if edges & yes and not four & yes), key=int.bit_count, default=free)
    choice = choices & -choices
    if not choice & free:
        raise ArithmeticError("unassigned variable expected")
    return 1 + solve(yes | choice, no) + solve(yes, no | choice)


if __name__ == "__main__":
    start = bit[frozenset((0, 1))]
    for i in (2, 4, 6):
        start |= bit[frozenset((0, 1, i, i+1))]
    print(len(pairs), "pair variables,", len(quartets), "quartet variables")
    print(len(complements), "complement pairs,", len(bounds), "overlap bounds,",
          len(extensions), "triple constraints")
    print(solve(start, 0), "search nodes, no assignment survives.")
