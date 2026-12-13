"""Third check. Run python3 -B audit.py [path to the eighth directory]."""
from pathlib import Path
from sys import argv

source = Path(argv[1]) if len(argv) > 1 else Path(__file__).resolve().parent
rows = [list(map(int, line.split())) for line in (source/'terms.txt').read_text().splitlines()]
assert len(rows) == 95


def literal(h):
    # Bit z of s[j] means z is a sum of j old terms with repetition.
    # The old elements include 0 for padding. No signed vectors here.
    a = [0, 1]
    one = True
    for k in range(2, 9):
        s = [1]
        for _ in range(h):
            old = s[-1]
            bits = 0
            for w in a:
                bits |= old << w
            s.append(bits)
        for x in range(a[-1] + 1, h*a[-1] + 2):
            first = next((m for m in range(1, h+1) if s[h] & (s[h-m] << (m*x))), 0)
            if not first:
                a.append(x)
                break
            assert first <= 2
            if k == 8 and first == 2:
                one = False
    return a[1:], one


def possible(w, r, p, n):
    # Charge the coefficient before imposing the next-weight envelope.
    # For d >= 0 the new bound is -(n*u) <= r-d*v <= (p-d)*u.
    # For d < 0 the new bound is -(n+d)*u <= r-d*v <= p*u.
    if len(w) == 1:
        return -n <= r <= p
    u, v = w[-2:]
    a, b = p*u-r, n*u+r
    return (any(possible(w[:-1], r-d*v, p-d, n)
                for d in range(max(0, -(a//(v-u))), min(p,b//v)+1))
            or any(possible(w[:-1], r-d*v, p, n+d)
                   for d in range(max(-n, -(a//v)), min(-1,b//(v-u))+1)))


single = {1,2,3,4,6,7,11,12,14,24,25,26,27,28,30,34,35,38,39,40,46,48,52,54,58,59,79}
failures = {}
for line in (source/'verification.txt').read_text().splitlines():
    if line.startswith('two '):
        _, h, x = line.split()
        assert int(h) not in failures
        failures[int(h)] = int(x)
assert set(failures) == set(range(1, 96)) - single
reversals = []
skipped = admissions = comparisons = 0
for order, (h, *a) in enumerate(rows, 1):
    assert order == h and len(a) == 8 and a[0] == 1
    if h <= 7:
        assert literal(h) == (a, h in single)
    for j in range(1, 8):
        assert a[j-1] < a[j] <= h*a[j-1]+1
        skipped += a[j]-a[j-1]-1
        # Include m=h explicitly even though m*x then exceeds h*w_max.
        for m in range(1, h+1):
            assert not possible(a[:j], m*a[j], h, h-m)
        admissions += 1
        if h > 1:
            comparisons += 1
            if prev[j] >= a[j]:
                reversals.append((h-1, j+1, prev[j], a[j], prev[j]-a[j]))
    if h in failures:
        x = failures[h]
        assert a[-2] < x < a[-1]
        assert not possible(a[:-1], x, h, h-1)
        assert possible(a[:-1], 2*x, h, h-2)
    prev = a
assert reversals == [(94, 8, 1784452381502, 1783862477264, 589904238)]
print('Literal multiset-sum bitsets reproduce orders 1..7 and the one-copy verdicts.')
print('Accepted terms checked with all multiplicities:', admissions)
print('Skipped integers in the 665 gaps:', skipped)
print('Orders with two-copy witnesses independently checked:', len(failures))
print('Adjacent comparisons:', comparisons)
print('Nonincreases (h, k, before, after, loss):', reversals)
