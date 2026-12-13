"""Standalone diagnostic for the A369303 internal review. Requires Python 3.10+."""
from array import array
from collections import defaultdict
from itertools import product
from random import Random

HEAD = (1,2,12,21,22,112,121,210,120,10,11,13,110,31,3,113,131,231,122,111,
        211,123,114,310,43,4,34,143,41,134,115,141,51,15,116,151,61,16,117,
        161,71,17,118,171,81,18,119,181,91,19,311,93,190,312,23,220,32,30,223,20,132,14,212,42,24,221)
FIXED = [1,2,10,11,2863,3164,3545,3947,6835,6947,7052]


def digits(n, b):
    out = []
    while n:
        n, d = divmod(n,b)
        out.append(d)
    return tuple(reversed(out))


def indexed(b, seed, size):
    """Scan candidates globally in increasing order, using inverted word lists."""
    if b < 2 or len(set(seed)) != len(seed) or len(seed)<2 or min(seed)<1:
        raise ValueError("Invalid seed or base")
    table = defaultdict(lambda: array('I'))
    at = defaultdict(int)
    used = set(seed)
    frontier = 0
    yield from seed
    r = seed[-2] % b
    last = seed[-1]
    for _ in range(len(seed), size):
        q = (r, digits(last,b)[0]) if r else (digits(last,b)[0],)
        row = table[q]
        i = at[q]
        while True:
            while i < len(row) and row[i] in used:
                i += 1
            if i < len(row):
                break
            frontier += 1
            if frontier in used:
                continue
            # A candidate is indexed at every occurrence of a nonzero digit
            # and every adjacent pair of nonzero digits. Duplicate occurrences
            # are harmless since each output enters the used set immediately.
            x = frontier
            right = 0
            while x:
                x, digit = divmod(x, b)
                if digit:
                    table[digit,].append(frontier)
                    if right:
                        table[digit,right].append(frontier)
                right = digit
        v = row[i]
        at[q] = i+1
        used.add(v)
        r, last = last % b, v
        yield v


def earliest_error(b, seed, seq):
    """Slow rule check. A witness may be an unused smaller candidate."""
    if tuple(seq[:len(seed)]) != seed:
        return 1
    seen = set(seed)
    for j in range(len(seed), len(seq)):
        q = digits(b*(seq[j-2]%b)+digits(seq[j-1], b)[0], b)
        v = seq[j]
        def matches(x):
            t = digits(x,b)
            return any(t[i:i+len(q)] == q for i in range(len(t)-len(q)+1))
        if (v<1 or v in seen or not matches(v) or
            any(matches(x) for x in range(1,v) if x not in seen)):
            return j+1
        seen.add(v)
    return None


def matrix_miss(b, same):
    """Store counts ending in the initial digit of the forbidden pair, or not."""
    a, z = 0, 1
    while True:
        yield a+z
        a, z = (z if same else a+z), (b-1)*(a+z) - (0 if same else a)


def onset(b):
    B = b-1
    for m, (f,g) in enumerate(zip(matrix_miss(b,True), matrix_miss(b,False))):
        if m<2:
            continue
        k = m-2
        T = b**k
        M = B*f+B*(B-1)*g+B**(m+1)
        L = (2*b+5)*M+b+3
        if 2<T and M < b*(b-1)*T and b*L<T:
            return k


def test():
    if not __debug__:
        raise ArithmeticError("Enable assertions")
    x = list(indexed(10,(1,2),10000))
    assert tuple(x[:len(HEAD)]) == HEAD
    assert [i for i,v in enumerate(x[:7052],1) if i==v] == FIXED
    assert earliest_error(10, (1,2), x[:100]) is None
    print("Source prefix and fixed indices through 7052 agree")
    corruptions = [(1, 9), (3,21), (6,12), (6, 120), (10,101)]
    for n, v in corruptions:
        wrong = x[:100]
        wrong[n-1] = v
        assert earliest_error(10, (1,2), wrong) == n
    print("Rejected altered seed, reversed request, repeat, skipped minimum and retained zero")
    r = Random(369303)
    cases = 0
    for b in (2,3,4,5,10,12,17,37,52):
        for s in (2,3,5,7):
            seed = tuple(r.sample(range(1,5000),s))
            seq = list(indexed(b,seed,70))
            assert earliest_error(b,seed,seq) is None
            cases += 1
    print("Least-unused rule checked from scratch in", cases, "base and seed cases")
    for b in range(2,7):
        B=b-1
        f = matrix_miss(b,True)
        for m in range(7):
            witness = sum(not any(a==B==c for a,c in zip(w,w[1:])) and any(w)
                          for w in product(range(b),repeat=m))
            assert witness == next(f)-1
    print("Lower-bound witness counts agree in 35 exhaustive small cases")
    assert [onset(b) for b in (2,3,4,5,10)] == [19,68,149,264,1458]
    print("Sufficient decimal threshold by transition counts", onset(10))
    for b,k,target in ((2,16,62575),(3,9,4546),(10,5,0)):
        T = b**k
        cur = 0
        expected = {3:0,4:0,5:0}
        for i,v in enumerate(indexed(b,(1,2),b*T-1),1):
            if v==i and i>= (b-1)*T:
                cur += 1
            if b==10 and v==i:
                for j in expected:
                    expected[j]+= 9*10**j<=i<10**(j+1)
        assert cur == target
        if b==10:
            assert expected == {3:1,4:0,5:0}
        print("Leading block in base", b, "at k =", k, "fixed", cur)


if __name__=='__main__':
    test()
