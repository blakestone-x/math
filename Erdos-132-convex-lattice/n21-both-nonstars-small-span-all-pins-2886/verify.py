from itertools import product
bands = [
    ((0,), (0, 1, 2), 2819),
    ((1,), (0, 1, 2), 2836),
    ((2,), (0,), 2880),
    ((2,), (1,), 2846),
    ((2,), (2,), 2829),
]
# Pin class 2 represents all counts of at least two.
for p, r in product(range(3), repeat=2):
    found = [n for ps, rs, n in bands if p in ps and r in rs]
    assert len(found) == 1
    print(p, r, found[0])
