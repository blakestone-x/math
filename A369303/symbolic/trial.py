"""Ninety-cutoff replay, adapted from ../windows/trial.py. Python 3.10+.

Default: compare exact digit search to literal simulation on short artificial
windows. --full is an executable prescription only, far too long to run.
"""
from functools import cache
from argparse import ArgumentParser
from verify import trial_width, W


def find(lo, hi, req, ban):
    """Least x in an equal-length decimal interval hitting req, avoiding ban."""
    a,b = str(lo),str(hi)
    assert lo <= hi and len(a)==len(b)
    if req in ban:
        return None

    @cache
    def visit(j, prev, lower, upper, hit):
        if j == len(a):
            return '' if hit else None
        m = int(a[j]) if lower else 0
        n = int(b[j]) if upper else 9
        for u in range(m,n+1):
            v = 10*prev+u
            if u in ban or v in ban:
                continue
            suffix = visit(j+1,u,lower and u==m,upper and u==n,
                           hit or u==req or v==req)
            if suffix is not None:
                return str(u)+suffix
        return None

    word = visit(0,0,True,True,False)
    visit.cache_clear()
    return None if word is None else int(word)


def candidate(regions, cuts, r):
    for lo,hi in regions:
        lo = max(lo, cuts.get(r,0)+1)
        if lo > hi:
            continue
        for end in sorted({hi} | {x for x in cuts.values() if lo<=x<hi}):
            ban = frozenset(t for t,x in cuts.items() if x>=lo)
            y = find(lo,end,r,ban)
            if y is not None:
                return y
            lo = end+1
    raise RuntimeError('Candidate bound failed')


def trials(T, width, horizon, cap, compare=False):
    cuts,regions = {},[]
    left = 0
    literal = set()
    for q in range(1,9):
        B = q*T
        n = horizon(q)
        w = width(q-1 if q>1 else 9)
        z = B-w
        assert z>max(cuts.values(),default=0)
        a,b = z-1,z
        regions.extend([(z+1,B-1),(B,B+100*n-1)])
        left += w-1
        if compare:
            literal.update(range(z+1,B))
            positive = set()
        for steps in range(1,cap+1):
            r = 10*(a%10)+int(str(b)[0])
            y = candidate(regions,cuts,r)
            if compare:
                matches = [x for x in literal if str(r) in str(x)]
                if matches:
                    x = min(matches)
                    literal.remove(x)
                else:
                    x = B
                    while x in positive or str(r) not in str(x):
                        x += 1
                    positive.add(x)
                assert x==y
            assert y>cuts.get(r,0) and 1<=r<=99 and r%10
            cuts[r] = y
            left -= (y<B)
            a,b = b,y
            if y==B:
                assert steps < cap and r==q and left>=0
                break
        else:
            raise RuntimeError('Step bound failed')
        regions.pop()
        if compare:
            assert left==len(literal)
            assert all(str(q) not in str(x) for x in literal)
            rebuilt = {x for u,v in regions for x in range(u,v+1)
                       if not any(x<=c and str(t) in str(x)
                                  for t,c in cuts.items())}
            assert rebuilt==literal
        print(q,w,steps,left,len(cuts))
    return int(left==0)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled')
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--full',action='store_true')
    if parser.parse_args().full:
        print('q width steps holes cutoffs')
        print('Eventual bit',trials(10**31,trial_width,lambda q:4*q*10**26,W))
    else:
        print('Artificial starts only, no evaluation of the eventual bit')
        print('q width steps holes cutoffs')
        for size in (10,100,200):
            trials(10**8,lambda d:size,lambda q:500*size,500*size,compare=True)
        print('Literal choices and all remaining hole sets agree')
