"""Direct checks for merging two arms. Standard Python 3."""
from itertools import product


def graph(parents, a, b):
    # Outside vertices numbered 1..p, with common junction zero.
    n = len(parents)+1+a+b
    g = [[] for _ in range(n)]
    for i, j in enumerate(parents, 1):
        g[i].append(j)
        g[j].append(i)
    i = len(parents)
    for length in (a, b):
        parent = 0
        for _ in range(length):
            i += 1
            g[i].append(parent)
            g[parent].append(i)
            parent = i
    return g


def scores(g):
    """Compute HT from directed hitting times and W from distances."""
    n = len(g)
    times = []
    total_distance = 0
    for t in range(n):
        order = [t]
        par = [-1]*n
        dist = [0]*n
        for u in order:
            for v in g[u]:
                if v != par[u]:
                    order.append(v)
                    par[v] = u
                    dist[v] = dist[u]+1
        # Mean time to reach the parent is the degree plus the sum
        # of these times for the children, by first-step analysis.
        cost = list(map(len, g))
        for v in order[:0:-1]:
            cost[par[v]] += cost[v]
        hit = [0]*n
        for v in order[1:]:
            hit[v] = cost[v]+hit[par[v]]
        times.append(hit)
        total_distance += sum(dist)
    ht = sum(max(times[i][j], times[j][i]) for i in range(n) for j in range(i))
    return ht, total_distance//2


def test(parents, a, b):
    ht1, w1 = scores(graph(parents, a, b))
    ht2, w2 = scores(graph(parents, a+b, 0))
    if not ht2-ht1 >= w2-w1 == a*b*len(parents):
        raise ArithmeticError((parents, a, b))


if __name__ == "__main__":
    for p in range(8):
        count = 0
        # Every rooted body can be ordered with parents before children.
        for parents in product(*(range(i) for i in range(1, p+1))):
            for a in range(1, (11-p)//2+1):
                for b in range(a, 12-p-a):
                    test(parents, a, b)
                    count += 1
        print(f"outside vertices {p}, checks {count}")
    for a,b,p in [(20,20,1),(4,35,8),(10,11,11),(1,1,63),(13,15,14)]:
        test(tuple(range(p)), a, b)
        test((0,)*p, a, b)
    print("Ten additional path and star checks passed.")
