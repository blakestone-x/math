"""Exact diagnostics, not an evaluation of the stabilized bit. Python >= 3.10."""
from fractions import Fraction as Q
from itertools import product


def arithmetic():
    # Ratio E_j/10^j is nonincreasing. Check its first required instance.
    m = 5000
    F = 90 * Q(99, 100)**(m//2)
    assert 23*F + Q(11, 10**m) <= Q(1, 10**6)
    c = Q(1, 10**4)
    assert 2*Q(1, 10**5) < c
    assert 2*c < Q(3, 10)
    assert 11*16*c + Q(1, 10**6) < Q(1, 4)
    print("Window inequalities pass at m = 5000")
    for e in (0, 1):
        u = Q(1+e, 9)
        lo = u / (9-e)
        assert (u+1+e)/10 == u
        print(f"e = {e}: [{lo}, {u}], width {u-lo}")


def label(x):
    """Arithmetic extraction of every admissible substring."""
    assert x > 0
    tail = x % 10
    words = set()
    while x:
        if x % 10:
            words.add(x % 10)
            if x % 100 >= 10:
                words.add(x % 100)
        lead = x
        x //= 10
    return lead, tail, words


def check_labels():
    m = 3
    L = 10**m
    checked = 0
    for p, delta in product(range(1, 10), range(-L, L)):
        def expected(k):
            if delta < 0:
                prefix = (str(p-1) if p > 1 else "") + "9"*(k-m)
            else:
                prefix = str(p) + "0"*(k-m)
            return prefix + str(delta % L).zfill(m)
        reference = label(p*10**(m+3) + delta)
        for k in (m+3, m+4, m+17):
            x = p*10**k + delta
            assert str(x) == expected(k)
            assert label(x) == reference
        checked += 1
    print("Paired complete request labels:", checked, "at three exponents")
    # Two initial nines matter in the left-hand prefix.
    assert 99 not in label(10**(m+1)-L)[2]
    assert 99 in label(10**(m+2)-L)[2]
    print("Negative control: one leading nine can lose request 99")


def literal(R, holes, steps):
    """Search from the least available candidate for every request."""
    previous, last = R-1, R
    used = set()
    for _ in range(steps):
        request = str(int(str(previous)[-1] + str(last)[0]))
        x = next((h for h in holes if h not in used and request in str(h)), None)
        if x is None:
            x = R + 1
            while x in used or request not in str(x):
                x += 1
        used.add(x)
        yield x
        previous, last = last, x


def indexed(R, holes, steps):
    """Independent increasing arithmetic substring index with lazy deletion."""
    queues = [[] for _ in range(100)]
    positions = [0] * 100
    used = set()

    def insert(x):
        for request in label(x)[2]:
            queues[request].append(x)

    for h in holes:
        insert(h)
    previous, last, top = R-1, R, R
    for _ in range(steps):
        request = 10*(previous % 10) + label(last)[0]
        queue = queues[request]
        while True:
            if positions[request] == len(queue):
                top += 1
                insert(top)
                continue
            x = queue[positions[request]]
            positions[request] += 1
            if x not in used:
                break
        used.add(x)
        yield x
        previous, last = last, x


def transitions():
    # Deliberately artificial clean starts. No assertion of reachability.
    # The window is only for testing the order-preserving label map.
    m, steps = 5, 260
    L = 10**m
    old_hits, cases, max_shift = 0, 0, 0
    for q, w in product(range(1, 10), (10, 16, 20)):
        offsets = [(p, u) for p in range(1, q) for u in range(1, 21)
                   if q-1 not in label(p*10**(m+3)-u)[2]]

        def setup(k):
            T = 10**k
            B = q*T
            holes = sorted(p*T-u for p, u in offsets)
            assert all(q-1 not in label(h)[2] for h in holes)
            return B-w, holes, steps

        R, holes, _ = setup(m+3)
        a = list(literal(R, holes, steps))
        assert a == list(indexed(R, holes, steps))
        assert max(a) < R+w+L
        hits = set(holes) & set(a)
        old_hits += len(hits)
        max_shift = max(max_shift, max(a)-R-w)
        Rp, hp, _ = setup(m+12)
        change = dict(zip(holes, hp))
        transported = [change.get(x, x+Rp-R) for x in a]
        assert transported == list(indexed(Rp, hp, steps))
        assert transported == list(literal(Rp, hp, steps))
        cases += 1
    assert old_hits
    print(f"Artificial boundary trials: {cases} x {steps} steps at two exponents")
    print("Earlier holes filled per exponent:", old_hits)
    print("Largest right offset:", max_shift)
    print("Literal and indexed searches agree, including paired older holes")
    print("The actual eventual bit has not been evaluated")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    arithmetic()
    check_labels()
    transitions()
