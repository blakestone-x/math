#!/usr/bin/env python3
"""Exact population, switch/leg topology, and pair-count checks."""

from itertools import product

def path_cells(name, order):
    labels = [f"{name}/{i}" for i in range(order)]
    return [(labels[i], labels[i+1]) if i%2 == 0 else (labels[i+1], labels[i])
            for i in range(order-1)]

def pair(x, y):
    return tuple(sorted((x, y)))

def switches(cells):
    out = set()
    for k in range(len(cells)-2):
        triple = set(cells[k:k+3])
        rows = {a for a,b in triple}
        cols = {b for a,b in triple}
        if len(rows) == len(cols) == 2:
            corner, = set(product(rows,cols))-triple
            out.add(pair(*corner))
    return out

def legs(blocks):
    out = set()
    for i,left_block in enumerate(blocks):
        left = left_block[-1]
        right = blocks[(i+1) % len(blocks)][0]
        if i == len(blocks)-1:
            right = right[::-1]  # endpoint exchange at wrap
        out |= {pair(left[0],right[1]), pair(left[1],right[0])}
    return out

# The same terminal cells before and after deleting an intermediate leaf.
long_path = path_cells("P",8)
bare_blocks = [path_cells(f"B{i}",2) for i in range(7)]
for pivot in range(1,7):
    before, after = long_path[pivot-1], long_path[pivot]
    common = f"P/{pivot}"
    assert common in before and common in after
    hidden = (common,"hidden") if pivot%2 == 0 else ("hidden",common)
    augmented = long_path[:pivot] + [hidden] + long_path[pivot:]
    assert augmented[0] == long_path[0] and augmented[-1] == long_path[-1]
    assert len(switches(long_path)-switches(augmented)) <= 2
    assert legs([long_path]+bare_blocks) == legs([augmented]+bare_blocks)

# Deleting a P3 changes no same-component switch, and only the merged-jump legs.
without_star = [long_path]+bare_blocks[:6]
star = path_cells("S",3)
for pos in range(len(without_star)+1):
    with_star = without_star[:pos]+[star]+without_star[pos:]
    assert len(legs(without_star)-legs(with_star)) == 2
    assert set().union(*(switches(x) for x in without_star)) == \
           set().union(*(switches(x) for x in with_star))

rows = set()
for n in (25,26):
    for a in range(22,23+(n-25)):
        f = n-a
        for R,u,others_extra in product(range(8,10),range(2),range(2)):
            beta = 1 + others_extra
            if a != R+14+u+others_extra:
                continue
            b = f-beta-u-1
            assert b >= 0
            assert not (u and others_extra)
            if u:
                assert b == 0
                changed_b, removed, extra_F = 2, 1, f
            elif others_extra:
                assert b == 0
                changed_b, removed, extra_F = 2, 3, 0
            else:
                changed_b, removed, extra_F = b, 0, 0
            cap = 2+3*changed_b + 2*removed + 2*f+extra_F+f
            assert cap <= n
            rows.add((n,a,R,u,others_extra,cap))
assert rows == {
    (25,22,8,0,0,14), (26,22,8,0,0,20), (26,23,9,0,0,14),
    (26,23,8,1,0,22), (26,23,8,0,1,23),
}
print("hidden-leaf candidate positions:", 6)
print("P3 deletion cyclic insertion positions:", 8)
print("original roster and third-rank caps:", sorted(rows))
