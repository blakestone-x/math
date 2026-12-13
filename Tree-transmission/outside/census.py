"""All unrooted trees through order 16 via multisets at their centroids."""
from itertools import combinations, combinations_with_replacement
from pathlib import Path


def trees(order, branches):
    def choose(s, limit, start=0):
        if not s:
            yield ()
            return
        for i in range(start, len(branches)):
            size, obj = branches[i]
            if size > min(s, limit):
                break
            for suffix in choose(s-size, limit, i):
                yield (obj,)+suffix

    if order <= 8:
        branches.extend((order, t) for t in choose(order-1, order-1))
    yield from choose(order-1, (order-1)//2)
    if order % 2 == 0:
        halves = [t for s,t in branches if 2*s == order]
        for a,b in combinations_with_replacement(halves,2):
            yield a+(b,)


def profile(tree):
    matrix = []

    def add(branch, parent=None):
        v = len(matrix)
        row = [1+x for x in matrix[parent]] if v else []
        for i,r in enumerate(matrix):
            r.append(row[i])
        matrix.append(row+[0])
        for child in branch:
            add(child,v)

    add(tree)
    t = sorted(map(sum,matrix))
    score = sum(y-x for x,y in combinations(t,2))
    tails = [sum(t[-k:])-sum(t[:k]) for k in range(1,len(t)//2+1)]
    hubs = [i for i,r in enumerate(matrix) if r.count(1)>=3]
    name = "several hubs"
    if len(hubs)==1:
        name = tuple(sorted(matrix[hubs[0]][i] for i,r in enumerate(matrix)
                            if r.count(1)==1))
    return max(map(max,matrix)), score, tails, name


def main():
    gaps = [list(map(int,row.split())) for row in
            Path(__file__).with_name("diameter.txt").read_text().splitlines()]
    total = matches = 0
    branches = []
    for n in range(1,17):
        values = set()
        high = [-1]*(n//2)
        outside = -1
        winners = []
        for count,tree in enumerate(trees(n,branches),1):
            d,score,t,name = profile(tree)
            values.add(score)
            if d == n-1:
                path = t
            if d <= n-4:
                high = list(map(max,high,t))
            if d <= n-3:
                if score > outside:
                    winners = []
                    outside = score
                if score == outside:
                    winners.append(name)
        total += count
        if n>=7:
            assert [n]+[x-y for x,y in zip(path,high)] == gaps[n-7]
            matches += n//2
        if n>=5:
            rank = 1+sum(x>outside for x in values)
            print(f"n={n} trees={count} outside={outside} rank={rank} arms={sorted(winners)}")
    print(f"Enumerated {total} unrooted trees through order 16.")
    print(f"All {matches} diameter-constrained gaps for orders 7 through 16 agree.")


if __name__ == "__main__":
    main()
