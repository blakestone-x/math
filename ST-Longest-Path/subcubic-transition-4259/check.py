from itertools import permutations, combinations, product

singles = [[(0,1)], [(1,0)], [(0,2)], [(2,0)], [(1,2)], [(2,1)]]
merged = [[(0,1),(0,2)], [(1,0)], [(2,0)], [(1,2)], [(2,1)]]

def works(order):
    for cuts in combinations(order, 3):
        for arcs in product(*cuts):
            if (len({tuple(sorted(e)) for e in arcs}) == 3
                and all(arcs[i][1] != arcs[(i+1)%3][0] for i in range(3))):
                return True
    return False

counts = []
for cuts in (singles, merged):
    orders = [(cuts[0],) + tail for tail in permutations(cuts[1:])]
    assert all(works(order) for order in orders)
    counts.append(len(orders))
assert counts == [120, 24]
print('PASS', counts)
