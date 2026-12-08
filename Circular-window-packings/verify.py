"""Direct packing checks for circular orders. Run with standard Python 3."""

from collections import deque
from itertools import permutations, product
from math import factorial, gcd, prod


def canonical(order):
    """Choose the rotation starting with the smallest label."""
    i = order.index(min(order))
    return order[i:] + order[:i]


def windows(order, k):
    doubled = order + order
    return {doubled[i : i + k] for i in range(len(order))}


def check_packing(orders, n, k):
    seen = set()
    for order in orders:
        assert sorted(order) == list(range(n))
        used = windows(order, k)
        assert len(used) == n and seen.isdisjoint(used)
        seen.update(used)
    return len(seen)


def permutation_from_cycles(n, cycles):
    image = list(range(n))
    for cycle in cycles:
        for i, value in enumerate(cycle):
            image[value - 1] = cycle[(i + 1) % len(cycle)] - 1
    return image


def full_cycle(successor):
    orbit = []
    point = 0
    while point not in orbit:
        orbit.append(point)
        point = successor[point]
    return tuple(orbit) if len(orbit) == len(successor) else None


def check_mathieu():
    # The ATLAS standard generators, expressed in its one-based labels.
    a = permutation_from_cycles(11, [(2, 10), (4, 11), (5, 7), (8, 9)])
    b = permutation_from_cycles(11, [(1, 4, 3, 8), (2, 5, 6, 9)])
    start = full_cycle([a[b[i]] for i in range(11)])
    assert start is not None
    orders = {start}
    queue = deque([start])
    while queue:
        order = queue.popleft()
        for g in (a, b):
            target = canonical(tuple(g[x] for x in order))
            if target not in orders:
                orders.add(target)
                queue.append(target)
    assert len(orders) == 720
    assert check_packing(orders, 11, 4) == prod(range(8, 12))
    print("n=11, k=4: 720 orders cover all 7920 ordered windows")


def check_projective(p):
    # Here the infinity point has label p. These direct examples use prime fields.
    maps = set()
    for a, b, c, d in product(range(p), repeat=4):
        if (a * d - b * c) % p == 0:
            continue
        coordinates = [(a * x + b, c * x + d) for x in range(p)] + [(a, c)]
        maps.add(tuple(num * pow(den, -1, p) % p if den % p else p
                       for num, den in coordinates))
    start = next(order for g in maps if (order := full_cycle(g)) is not None)
    orders = {canonical(tuple(g[x] for x in start)) for g in maps}
    assert len(orders) == p * (p - 1)
    assert check_packing(orders, p + 1, 3) == (p + 1) * p * (p - 1)
    print(f"n={p + 1}, k=3: {len(orders)} orders cover all ordered triples")
    if p >= 3:
        full_cycles = {cycle for g in maps if (cycle := full_cycle(g)) is not None}
        phi = sum(gcd(i, p + 1) == 1 for i in range(1, p + 2))
        assert len(full_cycles) == p * (p - 1) * phi // 2
        assert check_packing(full_cycles, p + 1, 4) == (p + 1) * len(full_cycles)
        print(f"n={p + 1}, k=4: {len(full_cycles)} projective orders verified")


def parity(order):
    return sum(x > y for i, x in enumerate(order) for y in order[i + 1 :]) % 2


def check_long_windows(n):
    orders = [(0,) + rest for rest in permutations(range(1, n))]
    if n % 2:
        packing = [w for w in orders if parity(w) == 0]
        assert len(packing) * 2 == factorial(n - 1)
    else:
        m = n // 2
        buckets = [[] for _ in range(n)]
        for w in orders:
            value = sum(i for i, label in enumerate(w) if label < m) + m * parity(w)
            buckets[value % n].append(w)
        candidates = [
            [w for j in range(m - 1) for w in buckets[(start + j) % n]] for start in range(n)
        ]
        packing = max(candidates, key=len)
        assert n * len(packing) >= (m - 1) * factorial(n - 1)
        if n == 8:
            assert len(candidates[2]) == 1944
    assert check_packing(packing, n, n - 2) == n * len(packing)
    print(f"n={n}, k={n - 2}: directly checked {len(packing)} orders")


if __name__ == "__main__":
    for prime in (2, 3, 5, 7, 11):
        check_projective(prime)
    check_mathieu()
    for n in range(4, 9):
        check_long_windows(n)
