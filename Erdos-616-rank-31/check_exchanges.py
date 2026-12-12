"""Finite checks on the sets used in the full-exchange obstruction."""
for x in range(4, 101):
    core = set(range(3*x + 1))
    X, Y, Z = (set(range(i*x, (i+1)*x)) for i in range(3))
    o = 3*x
    p, u, v, w, y, z = 0, 1, 2, 3, x, 2*x
    def swap(path):
        blocks = [X.copy(), Y.copy(), Z.copy()]
        center, last = o, 1
        for point in path:
            block, = [i for i, b in enumerate(blocks) if point in b]
            assert block != last
            blocks[block].remove(point)
            blocks[block].add(center)
            last, center = block, point
            assert core == set.union(*blocks) | {center}
        return blocks[last]
    U, V, W, H = (swap(path) for path in ((u,y,v),(z,w),(p,y),(p,z)))
    assert U == (X-{u,v}) | {o,y}
    assert V == (X-{w}) | {z}
    assert W == (Y-{y}) | {p}
    assert H == (Z-{z}) | {p}
    assert U | V | W | H == core
    assert U & V & W & H == {p}
    assert U & W == {p} and Z.isdisjoint(U | W)
    assert len(core - U - W - Z) == 2 and len(core - U - W) == x+2
print("Full-exchange set identities passed for 4 <= x <= 100.")
