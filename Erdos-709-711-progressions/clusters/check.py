"""Deterministic diagnostics for the rank argument, using exact integers."""
from collections import Counter
from fractions import Fraction
from itertools import product
from random import Random


def check(lines, L, t):
    m = len(lines)
    assert 2 <= t <= L and len({y for x,y in lines}) == m
    columns = [[x+j*y for x, y in lines] for j in range(L)]
    ranks = []
    for values in columns:
        order = sorted(range(m), key=lambda i: (values[i], lines[i][1]))
        row = [0]*m
        for r, i in enumerate(order, 1):
            row[i] = r
        ranks.append(row)
    changes = [[abs(u-v) for u,v in zip(a,b)] for a,b in zip(ranks,ranks[1:])]
    assert sum(map(sum,changes)) <= m*(m-1)
    S = sum(len(set(c)) for c in columns)
    assert S*(m*L+m*(m-1)) >= (m*L)**2

    def cost(h):
        total = sum(map(sum,changes[h:h+t-1]))
        distinct = sum(len(set(c)) for c in columns[h:h+t])
        return S*total + m*m*distinct

    h = min(range(0,L-t+1,t), key=cost)
    assert cost(h)*L <= 4*t*m*m*S
    keep = [i for i in range(m) if L*sum(row[i] for row in changes[h:h+t-1]) <= 8*t*m]
    assert 2*len(keep) >= m

    def slot(i, j):
        return (ranks[j][i]*L-1)//m

    groups = Counter(slot(i,h) for i in keep)
    assert max(groups.values()) <= (m+L-1)//L
    used = set()
    pairs = 0
    for j in range(h,h+t):
        values = columns[j]
        occupied = {(slot(i,j), values[i]) for i in range(m)}
        assert len(occupied) <= len(set(values)) + L
        pairs += len(occupied)
        for i in keep:
            assert abs(slot(i,h)-slot(i,j)) <= 8*t
            used.add((slot(i,h), values[i]))
    assert len(used) <= (16*t+1)*pairs
    return m-len(keep)


def test_columns(M, L, z):
    counts = Counter()
    lower = max((M+1)//2, M-M//L)
    for j in range(L):
        values = set()
        for d in range(lower,M+1):
            x = z+(-z)%d+j*d
            assert x % d == 0 and z <= x < z+L*M
            assert j*M-M <= x-z <= j*M+M
            values.add(x)
        counts.update(values)
    assert max(counts.values()) <= 5


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run without -O.")
    upper = Fraction(419, 250)
    a = 1/upper
    assert upper > Fraction(3, 2) and upper**3-4*upper+2 > 0
    assert (1-a)/(2-a) == Fraction(169,588) < Fraction(29,100)
    for power,target in [(Fraction(1,4),Fraction(8,25)),(Fraction(29,100),Fraction(29,100))]:
        assert Fraction(1,2) - power*a/(2-2*a) < target
    print("Exact exponent checks passed.")
    examples = discarded = 0
    for m in range(1, 7):
        for starts in product((-2,0,2),repeat=m):
            lines = list(zip(starts,range(1,m+1)))
            for L,t in [(3,3),(7,3),(15,5)]:
                examples += 1
                discarded += check(lines,L,t)
    rng = Random(709)
    for _ in range(250):
        m = rng.randrange(1,151)
        L = rng.randrange(10,150)
        d = rng.sample(range(-500,501),m)
        lines = [(rng.randrange(-10000,10001),slope) for slope in d]
        discarded += check(lines,L,rng.randrange(2,10))
        examples += 1
    lines = [(i*10000,i) for i in range(360)] + [(-h*(10**7+h)-100,10**7+h) for h in range(0,90,3)]
    discarded += check(lines,90,3)
    examples += 1
    assert discarded > 0
    print("Ordered line families", examples)
    print("Large rank changes discarded", discarded)
    blocks = 0
    for M in range(1,81):
        for L in range(2,21):
            for z in (-10**25,-1,1,10**34+3):
                test_columns(M,L,z)
                blocks += 1
    print("Blocks of multiples", blocks)
    print("All finite checks passed.")
