"""Independent finite diagnostics for the fast transitions."""
from itertools import accumulate, product
from queues import Decimal, Run, State


def words(n, age, tape):
    # Number of steps since the last one (capped at ten for the hit tape).
    if n == 0:
        yield ()
        return
    if tape or age < 9:
        for tail in words(n-1, min(10, age+1), tape):
            yield (0,)+tail
    if age >= (9 if tape else 8):
        for tail in words(n-1, 0, tape):
            yield (1,)+tail


def parity():
    # The two candidate paths start at (m,n)=(0,1),(1,0), translating
    # the tapes and the constant. Consider every allowed future word.
    yes = list(words(25, 10, 1))
    # The first one may be at any of the first ten positions.
    no = set()
    for first in range(10):
        for tail in words(24-first, 0, 0):
            no.add((0,)*first+(1,)+tail)
    cases = longest = 0
    for y,n,p in product(yes,no,range(3)):
        a = list(accumulate(y, initial=0))
        b = list(accumulate(n, initial=0))
        c = p-b[1]
        if not 0 <= c+a[1]-1 <= 2:
            continue
        i,j,t = 0,1,1
        for k in range(1,13):
            i,j = c+a[i]+b[t-i], c+a[j]+b[t-j]
            t += 2
            if i == j:
                break
        assert i == j
        cases += 1
        longest = max(longest,k)
    print('adjacent parity paths',cases,'maximum turns to merge',longest)


def summary(dec, prefix):
    start = prefix * 10**4
    flags = [dec.word in str(x) for x in range(start,start+10**4)]
    shifts = [int(h) - (i % 10 == dec.r) for i,h in enumerate(flags)]
    totals = list(accumulate(shifts, initial=0))
    high = list(accumulate(totals, max))
    gate = -1
    for j in range(0, 10**4, 10):
        if all(flags[j:j+10]) and totals[j+10] >= high[j]+5:
            gate = max(gate, totals[j+10]-5)
    s = dec.flag(prefix)
    assert dec.block(4,s) == (totals[-1], high[-1], gate)
    x = gate+1
    v = sum(max(totals[j:j+11])+1 >= max(x, high[j]) for j in range(0, 10**4, 10))
    assert dec.visits(4,s,x) == v
    for tape in (0,1):
        vals = [start+i for i,h in enumerate(flags) if h == bool(tape)]
        assert dec.sizes(4,s,tape) == (len(vals),sum(x%10 == dec.r for x in vals))


def direct(dec,x0,a,b,limit):
    """Two independent literal string searches with a set of used values."""
    seen = set()
    pos = [x0,x0]
    m = 0
    c = (a%10 == dec.r)+(b%10 == dec.r)
    yield State(0,m,c,a,b)
    for t in range(1, limit+1):
        req = (a%10 == dec.r)
        y = pos[req]
        while y in seen or (req and dec.word not in str(y)):
            y += 1
        pos[req] = y+1
        seen.add(y)
        if dec.word in str(y):
            m += 1
            c += not req
        a,b = b,y
        yield State(t,m,c,a,b)


def literal():
    heads = cuts = splits = summaries = 0
    reset = jump = 0
    for d,r in product(range(1,10),repeat=2):
        if d == r:
            continue
        dec = Decimal(d,r)
        for p in (0,r,10*r+d):
            summary(dec,p)
            summaries += 1
        for j,(a,b) in enumerate(product((0,r),repeat=2)):
            x0 = [1, 10**5+57*d+r, 1000*r+13*d, (10*r+d)*100+45][j]
            q = Run(dec,x0,a,b)
            ref = list(direct(dec,x0,a,b,2048))
            for t in (0,1,2,9,10,24,25,26,27,48,190,499,1003,2048):
                v = q.at(t)
                assert v == ref[t]
                heads += 1
                reset += q.last_reset > 0
                jump += q.jumps > 0
                if t in (27,499,2048):
                    low, high = q.cuts(v)
                    used = {st.b for st in ref[1:t+1]}
                    assert {i for i in range(x0,max(low,high)+1)
                            if i <= (high if dec.word in str(i) else low)} == used
                    cuts += 1
            length = 1739
            end = next((v.t-1 for v in ref[1:] if v.b >= x0+length), length)
            assert q.split(length) == ref[end]
            splits += 1
    print('literal four-digit score, reset, visit and tape summaries', summaries)
    print('literal endpoint comparisons',heads,'with reset',reset,'with parity jump',jump)
    print('entire occupied sets',cuts,'longest valid prefixes',splits)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    parity()
    literal()
