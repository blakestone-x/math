"""Exact certificates for the X class. Standard-library Python 3.10+."""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import product
from pathlib import Path

if not __debug__:
    raise SystemExit("Enable assertions.")
L, R, C, B, T = A = range(5)
COL = (0, 2, 1, 1, 1)
ROW = (1, 1, 1, 0, 2)
ALL = (1 << 25) - 1


def order(a, b):
    """Earlier point of type a vs later point of type b. True means smaller."""
    return (COL[a] <= COL[b],
            ROW[a] < ROW[b] or ROW[a] == ROW[b] != 1)


def legal(x, y, c, d):
    """Two points in order (x,y) are assigned target cells c,d."""
    if COL[c] != COL[d] and x != (COL[c] < COL[d]):
        return False
    if ROW[c] != ROW[d] and y != (ROW[c] < ROW[d]):
        return False
    return c != d or (x == y) == (c in (B, T))


ALLOWED = {(a, c): sum(1 << (5*b+d) for b, d in product(A, repeat=2)
                       if legal(*order(a, b), c, d))
           for a, c in product(A, repeat=2)}


def priority(a, c):
    """Lexicographic increase in (left,right,bottom,top) sizes."""
    return max(((i+1)*((c == s) - (a == s))
                for i, s in enumerate((T, B, R, L))), key=abs)


def canonical_step(state, a):
    if state is None:
        return None
    vertical, options = state
    if vertical and a in (L, R):
        return None
    result = set()
    for m, score in options:
        for c in A:
            if m & (1 << (5*a+c)):
                sign = priority(a, c)
                assert score == 0 or sign != -score
                result.add((m & ALLOWED[a, c], max(score, sign, key=abs)))
    return (a in (B, T), frozenset(result))


def automaton():
    initial = (False, frozenset(((ALL, 0),)))
    states = [initial]
    index = {initial: 0}
    matrix, accept = [], []
    for state in states:
        row = []
        for a in A:
            t = canonical_step(state, a)
            if t not in index:
                index[t] = len(states)
                states.append(t)
            row.append(index[t])
        matrix.append(row)
        accept.append(int(state is not None and all(v <= 0 for m, v in state[1])))
    print('canonical DFA states, accepting', len(states), sum(accept))
    assert (len(states), sum(accept)) == (2622, 214)
    return matrix, accept


NUM = (1, -18, 138, -589, 1539, -2544, 2620, -1509, 234, 274, -176, 32)
DEN = (1, -19, 155, -712, 2031, -3745, 4507, -3488, 1658, -436, 48)


def verify_gf(matrix, accept):
    # v[k] = M^k accept. A zero vector at k=14 proves the entire tail.
    v = [accept]
    for k in range(14):
        v.append([sum(v[-1][i] for i in row) for row in matrix])
    assert all(sum(d*v[14-j][i] for j, d in enumerate(DEN)) == 0
               for i in range(len(matrix)))
    assert tuple(sum(d*v[k-j][0] for j, d in enumerate(DEN) if j <= k)
                 for k in range(14)) == NUM+(0,0)
    factors = [(1, -1)]*3+[(1, -2), (1, -3), (1, -3, 1), (1, -4, 2)]
    poly = [1]
    for f in factors + [(1, -4)]:
        nxt = [0]*(len(poly)+len(f)-1)
        for i, a in enumerate(poly):
            for j, b in enumerate(f):
                nxt[i+j] += a*b
        if f == (1, -4):
            evaluate = lambda p: sum(a*Fraction(1, 4)**i for i, a in enumerate(p))
            assert evaluate(NUM)/evaluate(poly) == Fraction(16, 27)
        poly = nxt
    assert tuple(poly) == DEN
    print('all-state transfer identity and pole coefficient 16/27 verified')
    print('class sizes through 14', [u[0] for u in v])


# Basis. Appending the extra rightmost point (star) of the permutation:
# symbol i = 2*a + int(star value < letter value).
@lru_cache(None)
def maximal_step(masks, a, choices):
    result = set()
    for m in masks:
        for c in choices:
            if m & (1 << (5*a+c)):
                result.add(m & ALLOWED[a, c])
    keep = []
    for m in sorted(result, reverse=True):
        if all(m & old != m for old in keep):
            keep.append(m)
    return tuple(keep)


INITIAL = ((ALL,),)*5
SYMBOLS = tuple(range(10))
CHOICES = {i: tuple(tuple(c for c in A if legal(False, bool(i % 2), d, c))
                    for d in A) for i in SYMBOLS}


@lru_cache(None)
def step(state, i):
    return tuple(maximal_step(m, i//2, choices)
                 for m, choices in zip(state, CHOICES[i]))


@lru_cache(None)
def height(state):
    return max([0]+[1+height(t) for i in SYMBOLS if (t := step(state, i)) != state])


def decode(word):
    indices = range(len(word))
    xp = sorted(indices, key=lambda i: COL[word[i]//2])
    yp = sorted(indices, key=lambda i: (ROW[word[i]//2], -i if word[i]//2 <= C else i))
    below = sum(i % 2 == 0 for i in word)
    assert all(word[j] % 2 == (i >= below) for i, j in enumerate(yp))
    return tuple(yp.index(i)+1+(yp.index(i) >= below) for i in xp)+(below+1,)


def grid_exists(word):
    s = INITIAL
    for i in word:
        s = step(s, i)
    return any(s)


def basis():
    assert height(INITIAL) == 16 and height.cache_info().currsize == 681
    print('marked automaton states, max strict moves', height.cache_info().currsize,
          height(INITIAL))
    excluded, visits, rejects = set(), Counter(), Counter()

    def visit(s, word, available):
        visits[len(word)] += 1
        if not any(s):
            rejects[len(word)] += 1
            if all(grid_exists(word[:i]+word[i+1:]) for i in range(len(word))):
                excluded.add(decode(word))
            return
        for i in available:
            if word and word[-1]//2 in (B, T) and i//2 in (L, R):
                continue
            t = step(s, i)
            if s == t:
                continue
            later = tuple(j for j in available if j % 2 == i % 2 or
                          order(i//2, j//2)[1] == (i % 2 == 0))
            visit(t, word+(i,), later)

    visit(INITIAL, (), SYMBOLS)
    print('visited by word length', [visits[k] for k in range(max(visits)+1)])
    print('rejected by word length', [rejects[k] for k in range(max(visits)+1)])
    print('basis sizes by permutation length', dict(Counter(map(len, excluded))))
    assert len(excluded) == 92 and all(len(p) == 6 for p in excluded)
    expected = ''.join(''.join(map(str, p))+'\n' for p in sorted(excluded))
    assert Path(__file__).with_name('basis.txt').read_text() == expected


if __name__ == '__main__':
    verify_gf(*automaton())
    basis()
