"""Check the disjoint center/double word table, not geometric realizability."""
from collections import Counter
from itertools import combinations

def edge(a, b):
    return tuple(sorted((a, b)))

def classify(r, a, centers, chosen):
    seams = {i for i in range(2, r) if edge(i-1, i+1) in chosen}
    ordinary = len(chosen)-len(seams)
    if any(set(range(i, i+4)) <= seams for i in range(2, r-3)):
        return "four"
    assert len(chosen) == 6 and ordinary in (1, 2)
    # Canonical omitted centers (r>=8) or unique missing seam (r=7).
    missing = (set(range(2, r))-seams if r == 7
               else set(range(1, r+1))-centers)
    mirror = {r+1-x for x in missing}
    if sorted(mirror) < sorted(missing):
        missing = mirror
        seams = {r+1-x for x in seams}
    key = (r, tuple(sorted(missing)))
    table = {
        (7,(3,)):   ({2,4,5,6},   2, "split"),
        (7,(4,)):   ({2,3,5,6},   2, "terminal"),
        (8,(3,)):   ({3,5,6,7},   2, "split" if a == 9 else "marks"),
        (8,(4,)):   ({2,4,6,7},   2, "alternating"),
        (9,(2,4)):  ({2,4,6,7,8}, 1, "alternating"),
        (9,(3,5)):  ({3,5,7,8},   2, "alternating"),
        (9,(4,6)):  ({2,4,6,8},   2, "alternating"),
    }
    expected, count, route = table[key]
    assert seams == expected and ordinary == count
    if ordinary == 2:
        assert seams.intersection({2, 3, r-2, r-1})
        if r == 7 and a == 9:
            return "marks"
    return route

def run():
    total = Counter()
    for r in (7, 8, 9):
        order = list(range(1,r+1,2)) + list(range(2,r+1,2))
        gaps = [edge(order[i-1], order[i]) for i in range(r)]
        for a in (8,9):
            if a < r:
                continue
            for j in (6,7):
                out = Counter()
                for word in combinations(order, 7):
                    C = set(word)
                    eligible = [g for g in gaps if set(g) <= C]
                    for V in combinations(eligible, j):
                        out[classify(r, a, C, set(V))] += 1
                print(f"r={r} a={a} j0={j} n={sum(out.values())}", sorted(out.items()))
                total.update(out)
    print("all oriented words", sum(total.values()), sorted(total.items()))

if __name__ == "__main__":
    run()
