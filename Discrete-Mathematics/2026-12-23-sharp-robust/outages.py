"""Small analogues of the quartic construction and the quarter-turn repair.
Enumerate every target and every deletion set of less than m jump types.
The small moduli intentionally do not satisfy the large-size hypotheses.
"""
from itertools import combinations, product
from math import gcd, isqrt


def test(n, q, p, height, m):
    assert gcd(n, q*p) == gcd(q, p) == 1 and n % 4 == 0
    order = n*q*p
    # Small CRT lookup. All subsequent tests use one cyclic coordinate.
    crt = {(i % n, i % q, i % p): i for i in range(order)}
    assert len(crt) == order
    jumps = {crt[x % n, u % q, (x**2*u+x**5) % p]
             for x in range(1-n//2, n//2) if x
             for u in range(-height, height+1)}
    assert jumps == {-i % order for i in jumps}
    R = 1+isqrt(2*m-1)
    turn = n//4
    extra = {crt[turn, i, j] for i, j in product(range(q), range(R))}
    extra.update(crt[turn, i, j] for i, j in product(range(R), range(p)))
    jumps.update(extra, {-i % order for i in extra})
    assert 0 not in jumps and order//2 not in jumps and len(jumps) < order-1
    reps = sorted(i for i in jumps if i < order-i)
    print(f'n={n} q={q} p={p} H={height} m={m} N={order} D={len(jumps)}')
    for f in range(m):
        worst = order
        cases = 0
        for gone in combinations(reps, f):
            live = jumps.difference(gone, [order-i for i in gone])
            # Count x in live with x-z in live by bitset rotation.
            # This counts first steps since live is symmetric.
            bits = sum(1 << x for x in live)
            double = bits | (bits << order)
            hits = [(bits & (double >> z)).bit_count() for z in range(order)]
            if f == 0:
                assert hits == [sum((z-x) % order in live for x in live)
                                for z in range(order)]
                low = min(hits)
                labels = sorted({i % n for i, h in enumerate(hits) if h == low})
                print('  minimizing labels before failures', labels)
            worst = min(worst, min(hits))
            cases += 1
        need = 2*(m-f)
        print(f'  f={f}  deletion sets={cases}  min common={worst}  '
              f'needed={need}  {"PASS" if worst >= need else "SHORTFALL"}')


if __name__ == '__main__':
    for case in [(8, 7, 17, 4, 2), (8, 7, 17, 12, 2), (12, 5, 13, 3, 3),
                 (12, 7, 29, 5, 2), (16, 7, 37, 5, 2), (12, 7, 11, 5, 2),
                 (12, 7, 11, 6, 2), (12, 5, 7, 4, 3)]:
        test(*case)
