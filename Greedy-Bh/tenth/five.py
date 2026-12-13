"""Rebuild the first five rows from zero. No previous files or dependencies."""
from collections import Counter
from itertools import combinations_with_replacement
from math import comb


def check(ok):
    if not ok:
        raise ArithmeticError('small-order check failed')


def row(h):
    w = [0]
    print('order', h)
    for k in range(1, 11):
        sums = []
        for i in range(h+1):
            a = {sum(t) for t in combinations_with_replacement(w, i)}
            check(len(a) == comb(len(w)+i-1, i))
            sums.append(a)
        cost = {}
        for m in range(1, h+1):
            for p in sums[h]:
                for n in sums[h-m]:
                    x, r = divmod(p-n, m)
                    if r == 0 and x > w[-1]:
                        cost.setdefault(x, m)
        y = w[-1]+1
        while y in cost:
            y += 1
        mult = Counter(cost[x] for x in range(w[-1]+1, y))
        pairs = [(x, cost[x]) for x in range(w[-1]+1, y) if cost[x] >= 2]
        print(k, y, dict(sorted(mult.items())), pairs)
        if h < 5:
            check(max(mult, default=0) <= 2)
        elif k == 10:
            check(y == 27316 and mult == {1:14408, 2:1, 3:1})
            check(cost[21506] == 3 and 3*21506 + 6 + 1 == 5*w[-1])
        w.append(y)
    check(len({sum(t) for t in combinations_with_replacement(w,h)}) ==
          comb(len(w)+h-1, h))
    return w


def descend(w):
    print('remaining signed states after descending each weight')
    print(*w[:1:-1])
    for m in (1, 2, 3):
        states = {(m*21506,5,5-m)}
        counts = []
        for i in reversed(range(2,len(w))):
            states = {(t-k*w[i],p-max(k,0),n+min(k,0))
                      for t,p,n in states for k in range(-n,p+1)
                      if -(n+min(k,0))*w[i-1] <= t-k*w[i] <= (p-max(k,0))*w[i-1]}
            counts.append(len(states))
            if i == 3:
                print('m',m,'before weight 6',sorted(states))
        print('m',m,'counts',*counts)
        check(bool(states) == (m == 3))


if __name__ == '__main__':
    rows = [row(h) for h in range(1,6)]
    check(rows[-1] == [0,1,6,31,108,366,926,2286,5733,12905,27316])
    descend(rows[-1][:-1])
