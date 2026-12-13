"""Small independent diagnostics. Greedy continuation uses literal strings."""
from bisect import bisect_right
from digits import ALL, score, bare_last
from ranks import avoid


def literal(z):
    total = best = low = high = 0
    for a in z:
        total += a
        best = max(best, total-low)
        low = min(low, total)
        high = max(high, total)
    return total, high, total-low, best


def score_test():
    checks = 0
    for d in range(1, 10):
        for I in [(d,), (1, 2, 4), (3, 5, 7, 9), ALL]:
            for pref in ('0', '9', str(I[0]), f'{I[0]}{d}'):
                values = [pref+str(x).zfill(3) for x in range(1000)]
                matches = [any(f'{r}{d}' in x for r in I) for x in values]
                for k in ((0,) if I == ALL else (0, 12, 60)):
                    z = ([9-10*a for a in matches] if I==ALL else
                         [10000*((x%10 in I)-a)+k*len(I)
                          for x, a in enumerate(matches)])
                    hit = any(f'{r}{d}' in pref for r in I)
                    assert literal(z) == score(3,d,I,k,int(pref[-1]),hit)
                    checks += 1
    print('score tuples including hits', checks)


def tail_test():
    tests = 0
    for d in range(1, 8):
        B = (d+1)*10**7
        for no in (-1, d+1):
            n = 0
            for j in range(1, 10001):
                s = str(B-j)
                if str(no) not in s and not any(f'{r}{d}' in s for r in ALL):
                    n += 1
                assert n == bare_last(d,j,no,4)
                tests += 1
    print('exact bare terminal counts', tests)


def bias_test():
    tests = 0
    for d in (1, 3, 7, 9):
        for h in range(1, 4):
            deleted = [r for r in ALL if r!=d][:h]
            for K in [(), (d,), (1, 2, 3), (2, 4, 6, 8), ALL]:
                for p in range(10):
                    if p in deleted:
                        continue
                    n = 0
                    for x in range(1000):
                        w = str(p)+str(x).zfill(3)
                        n += (not any(str(r) in w for r in deleted)
                              and not any(f'{r}{d}' in w for r in K))
                    s = len(set(K).difference(deleted))
                    assert n == avoid(3,s,d in K,p in K,10-h)
                    tests += 1
    print('avoidance counts after digit deletion', tests)


def replay():
    # Independent local runs. Inputs are artificial.
    calls = holes = below = 0
    for d in range(1, 8):
        B = (d+1)*10**8
        W = 10000
        words = [str(x) for x in range(B-W, B)]
        bare = [not any(f'{r}{d}' in w for r in ALL) for w in words]
        counts = [0]
        for bit in reversed(bare):
            counts.append(counts[-1]+bit)
        suf = max(10*x-j for j, x in enumerate(counts))
        trap = (suf-1)//10 - 2
        L = bisect_right(counts, trap)-1
        assert trap>0 and L>0
        for u, v in ((2,1), (3,2), (9,6), (10,7), (6,10)):
            a, b = B-W-u, B-W-v
            alive = set(range(B-W, B))
            cursor = {}
            while True:
                r = a%10
                request = str(10*r+int(str(b)[0]))
                x = cursor.get(r, B-W)
                while x<B and (x not in alive or request not in str(x)):
                    x += 1
                calls += 1
                if x==B:
                    assert r
                    break
                cursor[r] = x+1
                alive.remove(x)
                a, b = b, x
            expected = [x for x in range(B-L,B) if bare[x-B]]
            assert len(expected)==trap and set(expected)<=alive
            holes += trap
            below += sum(str(d+1) not in str(x) for x in expected)
    print('short artificial runs', 35, 'steps to first crossing', calls)
    print('protected holes incl. repetitions', holes, 'missing next digit', below)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    score_test()
    tail_test()
    bias_test()
    replay()
