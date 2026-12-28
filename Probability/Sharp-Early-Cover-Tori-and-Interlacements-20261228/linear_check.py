"""Test the seam cut, Euler tour and decoding in Linear-rate.tex."""
from collections import Counter, defaultdict, deque
from itertools import product
from random import Random


def directions(d):
    return [tuple(s*(i == j) for i in range(d)) for j in range(d) for s in (-1, 1)]


def step(x, v, side):
    return tuple((a+b) % side for a, b in zip(x, v))


def adjacent(x, y):
    return sum(abs(i-j) for i, j in zip(x, y)) == 1


def boundary(x, side):
    return any(a in (0, side-1) for a in x)


def boundary_tree(side, d):
    root = (0,)*d
    todo = deque([root])
    parent = {root: None}
    dirs = directions(d)
    while todo:
        x = todo.popleft()
        for e in dirs:
            y = step(x, e, side)
            if adjacent(x, y) and boundary(y, side) and y not in parent:
                parent[y] = x
                todo.append(y)
    assert len(parent) == side**d-(side-2)**d
    return parent


def certify(w, side, base):
    n, d = len(w)-1, len(w[0])
    # Choose each seam by its own crossing count.
    count = [[0]*side for _ in range(d)]
    for x, y in zip(w, w[1:]):
        for j in range(d):
            if x[j] != y[j]:
                first = y[j] if (y[j]-x[j]) % side == 1 else x[j]
                count[j][first] += 1
    shift = tuple((-row.index(min(row))) % side for row in count)
    translated = [step(x, shift, side) for x in w]
    fragments = [[translated[0]]]
    for y in translated[1:]:
        if adjacent(fragments[-1][-1], y):
            fragments[-1].append(y)
        else:
            fragments.append([y])
    assert (len(fragments)-1)*side <= n
    # Tree on boundary plus paths joining the two potential exceptions.
    parent = dict(base)
    for v in (translated[0], translated[-1]):
        while v not in parent:
            y = (v[0]-1,)+v[1:]
            parent[v] = y
            v = y
    assert all(v in parent for part in fragments for v in (part[0], part[-1]))
    ends = [(a[0], a[-1]) for a in fragments]
    ends.extend((x, y) for x, y in parent.items() if y is not None)
    deg = Counter(x for pair in ends for x in pair)
    root = (0,)*d
    # Remove leaves to compute parity corrections without a matrix solver.
    children = Counter(y for y in parent.values() if y is not None)
    leaves = deque(x for x in parent if not children[x])
    while leaves:
        x = leaves.popleft()
        y = parent[x]
        if y is None:
            break
        if deg[x] % 2:
            ends.append((x, y))
            deg[x] += 1
            deg[y] += 1
        children[y] -= 1
        if not children[y]:
            leaves.append(y)
    assert all(k % 2 == 0 for k in deg.values())
    # Hierholzer with labels also for loops, parallel edges and reversals.
    graph = defaultdict(list)
    for i, (x, y) in enumerate(ends):
        graph[x].append((y, i, 0))
        graph[y].append((x, i, 1))
    stack = [(root, None, 0)]
    itinerary = []
    used = set()
    while stack:
        x = stack[-1][0]
        while graph[x] and graph[x][-1][1] in used:
            graph[x].pop()
        if not graph[x]:
            itinerary.append(stack.pop())
        else:
            item = graph[x].pop()
            used.add(item[1])
            stack.append(item)
    assert len(used) == len(ends) == len(itinerary)-1
    out = [root]
    encoding = [None]*len(fragments)
    for x, i, rev in list(reversed(itinerary))[1:]:
        if i < len(fragments):
            piece = fragments[i][::-1] if rev else fragments[i]
            assert out[-1] == piece[0]
            encoding[i] = len(out)-1, len(out)+len(piece)-2, rev
            out.extend(piece[1:])
        else:
            out.append(x)
        assert x == out[-1]
    assert out[0] == out[-1] == root
    assert len(set(out)) == side**d and all(map(adjacent, out, out[1:]))
    assert len(out)-1 <= n+2*(len(parent)-1)
    recovered = []
    for a, b, rev in encoding:
        piece = out[a:b+1]
        recovered.extend(piece[::-1] if rev else piece)
    unshift = tuple(-x for x in shift)
    assert [step(x, unshift, side) for x in recovered] == w
    return len(fragments), len(out)-len(w)


def exhaustive():
    side, d = 3, 2
    directions_list = directions(d)
    tree = boundary_tree(side, d)
    count = 0
    for steps in product(directions_list, repeat=8):
        w = [(0, 0)]
        for v in steps:
            w.append(step(w[-1], v, side))
        if len(set(w)) == 9:
            certify(w, side, tree)
            count += 1
    print(f"3x3 torus: all {count} Hamilton paths from (0,0) reassembled and decoded")


def samples():
    rnd = Random(20261228)
    for d, side in ((3, 3), (3, 4), (3, 6), (4, 3)):
        directions_list = directions(d)
        tree = boundary_tree(side, d)
        counts = []
        for _ in range(20):
            w = [(0,)*d]
            visited = set(w)
            while len(visited) < side**d:
                w.append(step(w[-1], rnd.choice(directions_list), side))
                visited.add(w[-1])
            for _ in range(rnd.randrange(side**d)):
                w.append(step(w[-1], rnd.choice(directions_list), side))
            counts.append(certify(w, side, tree))
        print(f"{side}^{d}: {len(counts)} paths, max fragments {max(x for x, y in counts)}, "
              f"max added steps {max(y for x, y in counts)}")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Use Python with assertions enabled")
    exhaustive()
    samples()
    print("PASS finite cut and reconstruction tests only")
