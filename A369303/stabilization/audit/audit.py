"""Independent arithmetic, padding and moving-state stress tests. Python 3.10+."""
from decimal import Decimal
from fractions import Fraction as Q
from itertools import product
from random import Random

WORDS = tuple(str(r) for r in range(1,100) if r%10)
assert len(WORDS) == 90


def arithmetic():
    # F_j = 90*99^floor(j/2)*10^(j%2), by expanding the manuscript definition.
    def errors(j):
        return 23*90*(99**(j//2))*(10**(j%2))+11
    m = 5000
    L = 10**m
    T = 1000*L
    U = T//10
    assert 10**6 * errors(m) < L
    assert all(errors(j+1) <= 10*errors(j) for j in range(4998, 5011))
    assert T//10**6 + errors(m+3) < U//100
    assert 4*U//100 >= 3*L//10
    w = L//10000
    assert 2*errors(m+1) < w+1
    assert 2*w*10 < 10*L and 2*w < 3*L//10
    assert 11*(8*2*w)+errors(m) < L//4
    for e in range(2):
        y = Q(1+e,9)
        lower, upper = y/(9-e), (y+1+e)/10
        assert y == upper and lower < upper
        print(f'bit {e}, range [{lower}, {upper}], width {upper-lower}')
    print('Exact windows, descent overlap and error bounds passed.')


def signature(n):
    s = str(Decimal(n))
    allowed = frozenset(w for w in WORDS if w in s)
    return (s[0], s[-1], allowed)


def giant():
    # Validate labels at actual theorem lengths, including changes at both joins.
    L = 10**5000
    points = [0,1,2,8,9,10,11,12,90,98,99,100,123456789,10**4996-1,
              2*10**4996,L//4-1,L//4,L//2-1]
    offsets = sorted(set(points+[-p for p in points]))
    T1, T2 = 10**5003,10**6027
    checks = 0
    older = [0,0]
    for q, offset in product(range(1,10), offsets):
        n1, n2 = q*T1+offset,q*T2+offset
        assert n1 > older[0] and n2 > older[1]
        older = [n1,n2]
        assert signature(n1) == signature(n2)
        checks += 1
    print(f'Exact signatures for {checks} offsets at exponents 5003 and 6027.')


class Trial:
    """Per-request cursors on the ordered list of original available values."""
    def __init__(self,k,q,w,holes):
        t = 10**k
        self.boundary = q*t
        self.digit = str(q)
        self.R = self.boundary-w
        self.past = (self.R-1,self.R)
        self.earlier = sorted(p*t-u for p,u in holes)
        self.used = set()
        self.top = self.R
        self.cursor = {word:0 for word in WORDS}
        self.first_clean = None
        self.old_left = None
        self.old_hits = 0
        self.clean_count = 0
        self.skips = set(self.earlier)
        self.limit = max(self.boundary,self.R)+10**5
        self.nonrecord = 0
        leader = str(self.R)[0]
        assert all(leader not in str(v) for v in self.earlier)

    def value(self,i):
        if i < len(self.earlier):
            return self.earlier[i]
        return self.R+1+i-len(self.earlier)

    def advance(self):
        left, right = self.past
        word = str(10*(left%10)+int(str(right)[0]))
        i = self.cursor[word]
        while True:
            v = self.value(i)
            assert v < self.limit
            if v not in self.used and word in str(v):
                break
            i += 1
        self.cursor[word] = i+1
        self.used.add(v)
        self.past = (right, v)
        new = v > self.top
        if new:
            self.skips.update(range(self.top+1,v))
            self.top = v
        else:
            self.nonrecord += 1
            self.skips.remove(v)
            if v <= self.R:
                self.old_hits += 1
        clean = (new and v>=self.boundary and right == v-1 and
                 all(self.digit not in str(h) for h in self.skips))
        if clean:
            self.clean_count += 1
            assert all(h < self.boundary for h in self.skips)
            if self.first_clean is None:
                self.first_clean = v-self.boundary
                self.old_left = self.skips.copy()
        if self.first_clean is not None:
            assert self.old_left <= self.skips
            assert len(self.old_left) == sum(h < self.boundary for h in self.skips)
        return (word,i,new,clean,self.top-self.boundary,len(self.skips))


def trials():
    rng = Random(316937)
    starts = steps = cleans = hits = reached = 0
    for q, w in product(range(1,10), (1,20,76,200)):
        h = [(p,u) for p in range(1,q) for u in range(1,120)
             if str(q-1) not in str(p*10**8-u) and rng.randrange(3)==1]
        a = Trial(8,q,w,h)
        b = Trial(23,q,w,h)
        for _ in range(800):
            assert a.advance() == b.advance()
            steps += 1
        starts += 1
        hits += a.old_hits
        cleans += a.clean_count
        reached += int(a.first_clean is not None)
    print(f'Paired trials {starts}, steps {steps}, initial hole fills {hits}.')
    print(f'Clean records {cleans}, trials reaching one {reached}.')
    # Force clean records by a carry into a prefix containing every rq.
    # Before the carry the last 9q may be missing, permitting skips and fills.
    new, extra_fills, occupied = 0, 0, 0
    for q in range(1,10):
        tail = int(''.join(str(r)+str(q) for r in range(1,10))+'000')
        h = [(p,u) for p in range(1,q+1) for u in range(1,101)
             if str(q) not in str(p*10**26-u)]
        a = Trial(26,q,40-tail,h)
        b = Trial(43,q,40-tail,h)
        for _ in range(500):
            assert a.advance() == b.advance()
        assert a.first_clean is not None
        assert a.old_hits == 0 and a.old_left == set(a.earlier)
        occupied += int(bool(a.old_left))
        extra_fills += a.nonrecord
        new += a.clean_count
    assert extra_fills and occupied
    print(f'Extra paired carries 9, clean records {new}, fresh fills {extra_fills}.')
    print(f'Paired carries preserving nonempty earlier hole sets {occupied}.')
    print('Artificial starts only. No extrapolation to the eventual bit.')


if __name__ == '__main__':
    assert __debug__
    arithmetic()
    giant()
    trials()
