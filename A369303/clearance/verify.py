"""Exact prefix and suffix checks for the inherited-predecessor test.

Python 3.10+, standard library.  The main loop enumerates just three of the
four forced low-digit pairs in the four-digit case.  No sequence simulation here.
"""
from functools import cache
from itertools import combinations

L = 95045658763195997638984
A = 10866939237259914118047
X = 762499536049318910019
K = 9924336348768124518781
U = 731727551258172315670
LOW = tuple(range(1, 7))


def pairs(digits):
    return tuple((9, t) for t in digits)


def tails(w, blocked=()):
    # B-j ends with the complement of j-1, padded to the suffix width.
    # The shared prefix ends in 9. No removed pair involves the leading 7.
    suffix = ['9'+str(1000-j).zfill(3) for j in range(1, w+1)]
    suffix = [s for s in suffix if not any(str(a)+str(b) in s for a, b in blocked)]
    return (sum('8' not in s and not any(str(r)+'7' in s for r in range(1, 10))
                for s in suffix),
            sum('8' in s for s in suffix), sum(s[-1]=='0' for s in suffix))


def band(blocked=(), omitted=()):
    """Return (bare, bare without 8) avoiding specified pairs and digits.

    Count over [B-L,B-100), with a fixed preceding 9. Fold allowed 23-digit
    words from left to right, remembering tight comparisons and final digit.
    Only the last two digits distinguish the upper bound from all nines.
    """
    forbidden = [set() for _ in range(10)]
    for d in range(1, 10):
        forbidden[d].add(7)
    for a, b in blocked:
        forbidden[a].add(b)
    digits = tuple(i for i in range(10) if i not in omitted)
    start = tuple(map(int, str(10**23-L).zfill(23)))
    end = tuple(map(int, str(10**23-101).zfill(23)))

    @cache
    def walk(j, prev, lo, hi):
        if j==23:
            return (1,1)
        total = miss = 0
        for d in digits:
            if d in forbidden[prev] or (lo and d<start[j]) or (hi and d>end[j]):
                continue
            a, b = walk(j+1, d, lo and d==start[j], hi and d==end[j])
            total += a
            if d!=8:
                miss += b
        return total, miss
    value = walk(0, 9, True, True)
    walk.cache_clear()
    return value


def options(case):
    if case=='five':
        for D in combinations(LOW, 5):
            yield D, (), ()
    elif case=='singleton':
        # The singleton label is allowed to be any low digit for this bound.
        for D in combinations(LOW, 4):
            for t in LOW:
                yield D, (), (t,)
    elif case=='extra':
        for D in combinations(LOW, 4):
            extra = [(r,t) for r in LOW if r not in D for t in LOW]
            for P in combinations(extra, 3):
                yield D, P, ()
    else:
        raise ValueError(case)


def main():
    for w,expected in [(10,(8,1,1)),(100,(65,19,10)),(1000,(528,271,100))]:
        x,y,z = tails(w)
        assert (x,y,z)==expected
        print('width', w, 'targets', x, 'with 8', y, 'zeros', z,
              'deficit after two exceptions', x-y-z-2)
    for D in combinations(LOW,4):
        assert tails(100,pairs(D))==(29,15,6)
    print('four low digits, 15 cases, residual counts', 29,15,6, 'deficit', 29-15-6-2)
    full = band()
    assert full==(A-82,X-65) and all(a>b for a,b in zip(full,(K,U)))
    print('whole outside band', *full)
    print('minimum forced counts outside the last hundred')
    for case in ('five','singleton','extra'):
        least = [None,None]
        for n,key in enumerate(options(case),1):
            D,P,O = key
            free = band(pairs(D)+P,O)
            for i in (0,1):
                cand = (full[i]-free[i],key)
                if least[i] is None or cand<least[i]:
                    least[i] = cand
        print(case, 'cases', n)
        for label,(v,key) in zip(('bare','no8'),least):
            print(' ', label,v,'witness',*key)
        assert least[0][0]>=K and least[1][0]>=U
        if case=='five':
            assert (least[0][0],least[1][0])==(K,U)
    assert K*10000>9132*A and U*10000>9596*X
    print('thresholds', K,U)
    print('maximum numbers still unused',A-K,X-U)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    main()
