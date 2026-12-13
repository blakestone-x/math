"""Small literal checks of the score and queue identities, Python 3.10+."""
from itertools import combinations
from verify import marker, matched, scores


def direct(values):
    # Independent extremum calculation from cumulative sums.
    total = least = greatest = interval = 0
    for v in values:
        total += v
        interval = max(interval, total-least)
        least = min(least,total)
        greatest = max(greatest,total)
    return total,greatest,total-least,interval


def score_check():
    largest = [0,0,0]
    cases = 0
    for d in [9]+list(range(1,8)):
        begin = '999'+marker(d)[:12]
        pair = tuple(r for r in range(1,10) if f'{r}{d}' not in begin)
        assert len(pair)==2 and d not in pair
        for I in [pair,(pair[0],),(pair[1],),tuple(range(1,10))]:
            k = {9:0,1:100,2:160}[len(I)]
            flags = tuple(f'{r}{d}' for r in I)
            def weight(word,already=False):
                hit = already or any(flag in word for flag in flags)
                if len(I)==9:
                    return 9-10*hit
                return 10000*((int(word[-1]) in I)-hit)+k
            for p in (0,I[0]):
                assert direct(weight(str(p)+f'{i:04d}') for i in range(10000)) == scores(4,d,I,p,k)
                cases += 1
            if len(I)<9:
                assert direct(weight(f'{i:04d}',True) for i in range(10000))==matched(4,I,k)
                cases += 1
                row = scores(28,d,I,0,k)
                largest[len(I)] = max(largest[len(I)],row[3])
    print('literal four-digit score tuples',cases)
    print('largest integer maxima before division by 10000, one and two types',*largest[1:])


def balance_check():
    cases = contacts = 0
    for d in range(1,10):
        # A fictive clean start with constant leading digit.
        start = d*10**6
        answers = [start-1,start]
        holes = set()
        maximum = start
        selectors = []
        for _ in range(150):
            r = answers[-2]%10
            selectors.append(r)
            req = str(10*r+d)
            y = start+1
            while y in answers or req not in str(y):
                y += 1
            assert y < (d+1)*10**6
            answers.append(y)
            if y>maximum:
                holes.update(range(maximum+1,y))
                maximum = y
            else:
                holes.remove(y)
        flags = {x:{r for r in range(1,10) if f'{r}{d}' in str(x)}
                 for x in range(start+1,maximum+1)}
        for n in range(1,10):
            for subset in combinations(range(1,10),n):
                I = set(subset)
                def score(x):
                    return (x%10 in I)-bool(flags[x] & I)
                outside = sum(r not in I and bool(flags[x] & I)
                              for r,x in zip(selectors,answers[2:]))
                discrepancy = sum(x%10 in I for x in answers[:2])-sum(x%10 in I for x in answers[-2:])
                assert abs(discrepancy)<=2
                assert sum(score(x) for x in holes)==sum(map(score,flags))+outside+discrepancy
                cases += 1
                contacts += int(outside>0)
    print('balance identities',cases,'including cases with outside choices',contacts)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Run with assertions enabled')
    score_check()
    balance_check()
