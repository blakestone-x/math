"""Exact, finite cross-checks for the seven-letter paperfolding word. Python 3.9+."""

from itertools import product


TABLE = {
    (1, 1): (169, 169, 117, 32),
    (1, -1): (323, 271, 326, 326),
    (-1, 1): (169, 169, 271, 323),
    (-1, -1): (323, 271, 117, 23),
}


def check_residues():
    assert set(sum(TABLE.values(), ())) == {23, 32, 117, 169, 271, 323, 326}
    for (e, lam), block in TABLE.items():
        for i in (0, 1):
            sign = (-1)**i
            m, n = lam + 2*i*e, lam - i*e
            x, y = block[2*i:2*i+2]
            assert (x - sign*(4+44*n)) % 121 == 0
            assert (y - 4*sign*m) % 11 == 0
            assert (x - sign*n) % 3 == 0
            assert (y - sign*(4+3*n)) % 9 == 0
    assert all((2*(x*x+y*y)-12*x*y) % 11 for x, y in product(range(11), repeat=2)
               if x or y)
    print("four residue rows and 120 nonzero field pairs verified")


def children(state):
    # State at r = ((-1)^r, lambda[r], lambda[r+1]).
    e, x, _ = state
    return (1, e, x), (-1, x, -e)


def language():
    initial = (1, 1, 1)
    states = {initial}
    while True:
        new = states | {t for s in states for t in children(s)}
        if new == states:
            break
        states = new
    assert children(initial)[0] == initial
    pairs = {children(s) for s in states}
    while True:
        new = pairs | {(children(s)[1], children(t)[0]) for s, t in pairs}
        if new == pairs:
            return pairs
        pairs = new


def factors(pairs, length):
    states = {s for pair in pairs for s in pair}
    images = {s: TABLE[s[0], s[2]] for s in states}
    while len(next(iter(images.values()))) < length:
        images = {s: images[children(s)[0]] + images[children(s)[1]]
                  for s in states}
    for s, t in pairs:
        block = images[s] + images[t]
        for i in range(len(images[s])):
            yield i % 2, block[i:i+length]


def exact_hankel(word):
    n = (len(word)+1)//2
    a = [list(word[j:j+n]) for j in range(n)]
    last = 1
    for k in range(n-1):
        pivot = a[k][k]
        # A zero leading pivot would itself be a counterexample at smaller order.
        assert pivot != 0
        for i in range(k+1, n):
            for j in range(k+1, n):
                t = pivot*a[i][j] - a[i][k]*a[k][j]
                a[i][j], remainder = divmod(t, last)
                assert remainder == 0
        last = pivot
    return a[-1][-1]


def main():
    check_residues()
    pairs = language()
    print("adjacent state pairs", len(pairs))
    totals, lifted = [0, 0], [0, 0]
    cutoff = 24
    for n in range(1, cutoff+1):
        for parity, word in set(factors(pairs, 2*n-1)):
            p = (11, 3)[parity]
            value = exact_hankel(word)
            assert value % (p*p)
            totals[parity] += 1
            if value % p == 0:
                assert n % 2
                lifted[parity] += 1
    print("all shifts through order", cutoff)
    for i, p in enumerate((11, 3)):
        print(f"shift parity {i}, p = {p}, distinct factors by order {totals[i]}, "
              f"valuation one {lifted[i]}")


if __name__ == "__main__":
    main()
