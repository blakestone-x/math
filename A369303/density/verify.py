"""Exact diagnostics for the A369303 density theorem. Python >= 3.10."""
from array import array
from fractions import Fraction as Q
from itertools import product
from collections import deque

# Shannon, OEIS A369303, revision 11.
PREFIX = (
    1,2,12,21,22,112,121,210,120,10,11,13,110,31,3,113,131,231,122,111,
    211,123,114,310,43,4,34,143,41,134,115,141,51,15,116,151,61,16,117,
    161,71,17,118,171,81,18,119,181,91,19,311,93,190,312,23,220,32,30,
    223,20,132,14,212,42,24,221,
)
FIXED = [1, 2, 10, 11, 2863, 3164, 3545, 3947, 6835, 6947, 7052]


def inverted(seed, n):
    """Index substrings arithmetically in a single increasing scan."""
    used, a = set(seed), list(seed)
    queues = [array("I") for _ in range(100)]
    offsets = [0]*100
    top = 0
    while len(a) < n:
        lead = a[-1]
        while lead >= 10:
            lead //= 10
        r = 10 * (a[-2] % 10) + lead
        q = queues[r]
        while True:
            if offsets[r] < len(q):
                x = q[offsets[r]]
                offsets[r] += 1
                if x not in used:
                    break
                continue
            top += 1
            if top in used:
                continue
            v = top
            while v:
                if v % 10:
                    queues[v % 10].append(top)
                    if v % 100 >= 10:
                        queues[v % 100].append(top)
                v //= 10
        a.append(x)
        used.add(x)
    return a


def direct(seed, n):
    """Literal string rule, restarting the candidate search at 1."""
    used, a = set(seed), list(seed)
    while len(a) < n:
        word = str(int(str(a[-2])[-1] + str(a[-1])[0]))
        x = 1
        while x in used or word not in str(x):
            x += 1
        used.add(x)
        a.append(x)
    return a


def finite():
    a = inverted((1, 2), 999999)
    assert tuple(a[:len(PREFIX)]) == PREFIX
    assert [j for j, v in enumerate(a[:7052], 1) if j == v] == FIXED
    assert direct((1, 2), 10000) == a[:10000]
    for seed in [(2001, 7, 3, 1), (10, 20), (701, 42, 6), (91, 9, 1, 10)]:
        assert direct(seed, 500) == inverted(seed, 500)
    print("Source prefix 66, fixed through 7052, independent agreement through 10000")
    print("Four additional seeds agree through 500")
    print("k    fixed 1-7    fixed 8    fixed 9   total fixed through 10^(k+1)-1")
    running = 0
    for k in range(6):
        t = 10**k
        counts = [sum(a[i-1] == i for i in range(c*t, d*t))
                  for c, d in ((1, 8), (8, 9), (9, 10))]
        running += sum(counts)
        print(f"{k} {counts[0]:12} {counts[1]:10} {counts[2]:10} {running:13}")


def requests(word, ceiling):
    return {10*r+h for r in range(10) for h in (*range(1, ceiling+1), 9)
            if str(10*r+h) in word}


def endgame(ceiling):
    """Explore a relaxation starting just after the output T-12.

    Each output >= T is represented by None. Its leading and last digits
    may be chosen independently, once each, when needed. The mask uses
    bit j for T-j. Largest j gives the least eligible value.
    """
    words = {j: str(10**6-j) for j in range(1, 13)}
    assert all(requests(str(10**k-j), ceiling) == requests(words[j], ceiling)
               for j in words for k in (4, 5, 10, 31))
    if ceiling == 7:
        for j in (12, 11, 10, 2, 1):
            print(f"T-{j:2}   {words[j]}   {sorted(requests(words[j], ceiling))}")
        assert all(requests(words[j], ceiling) == {9, 99} for j in (12,10,2,1))
        assert requests(words[11], ceiling) == {9, 89, 99}
    match = {q: sum(1 << j for j in range(1,12) if str(q) in words[j])
             for q in range(1,100)}
    # A candidate with no extra eligible request would have lost to T-12.
    mandatory = sum(1 << j for j in range(1,12)
                    if requests(words[j], ceiling) <= requests(words[12], ceiling))
    assert mandatory & 2
    start = [(mask, r, 8) for mask in range(0, 1 << 12, 2)
             if mask & mandatory == mandatory for r in range(10)]
    todo, seen = deque(start), set(start)
    reached = False
    while todo:
        mask, penult, last = todo.popleft()
        assert mask & 2
        leading = range(1, ceiling+1) if last is None else (9,)
        endings = range(10) if penult is None else (penult,)
        for h, r in product(leading, endings):
            eligible = mask & match[10*r+h]
            if eligible:
                j = eligible.bit_length()-1
                if j == 1:
                    reached = True
                    continue
                state = (mask ^ (1 << j), last, (-j) % 10)
            else:
                state = (mask, last, None)
            if state not in seen:
                seen.add(state)
                todo.append(state)
    print(f"Other leads 1..{ceiling}: starts {len(start)}, states {len(seen)}, "
          f"T-1 reachable {reached}")
    return reached


def threshold():
    f0, f, g0, g = 10, 99, 10, 99
    for k in range(10000):
        t = 10**k
        m = 9*f + 72*g + 9**(k+3)
        w = 12*(2*m+1)
        if k >= 4 and 20 < t and 1000*(w+m+12) < t:
            print(f"First k passing the sufficient decimal size test: {k}")
            return
        f0, f = f, 9*(f+f0)
        g0, g = g, 10*g-g0
    raise AssertionError("threshold not reached")


def algebra():
    for e in (0, 1):
        x = Q(1+e,9)
        assert (x+1+e)/10 == x
        print(f"Eventual {e}: [{x/(9-e)}, {x}], width {x-x/(9-e)}")
    x = Q(4,33)
    assert (2+x)/10 == 10*x-1 == Q(7,33)
    assert (2+x)/10-x/8 == Q(13,66)
    print("Mixed lower bound 13/66, attained by the abstract alternating profile")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    finite()
    print("Value  representative  admissible requests with leading 8 excluded")
    assert not endgame(7)
    assert endgame(8)  # Relaxation only. This is not a sequence witness.
    threshold()
    algebra()
