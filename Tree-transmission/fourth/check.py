"""Checks of the moving leaf, omitted increments and small-order cutoffs."""
from math import isqrt
from census import profile


def spider(*lengths):
    adj = [[]]
    for length in lengths:
        u = 0
        for _ in range(length):
            adj[u].append(len(adj))
            adj.append([u])
            u = len(adj)-1
    return adj


def insertion(n, k, i):
    m, e = divmod(n, 2)
    u = k//2
    U = k*k//4 + (u if (n-k)%2 == 0 else 0)
    g = i*(i-1+e)
    # kth old value in decreasing order for the central placement.
    h = m-(k-1)//2
    H = h*(h-1+e) - (e if k%2 == 0 else 0)
    def W(j):
        return sum(min(i,t) for t in range(1,(j-e)//2+1))
    def V(j):
        return sum(min(i,t) for t in range(m-j//2,m))
    return (U+2*V(k)-2*W(k),
            n-2+g+2*V(k)-2*W(k-1),
            U+H-(n-2)-g+2*V(k-1)-2*W(k))


def route_table():
    def cost(r,t,b):
        weights = sorted([t]*r + list(range(1,b+1)), reverse=True)
        return sum(w*(e+2*j) for j,w in enumerate(weights))

    for e in (0,1):
        for k in (2,3,4):
            B = ((0,0,0,2,4), (0,0,1,2,6))[e][k]
            low = [min(cost(r,k//2,b) + cost(3-e-r,(k+1)//2,k-1-b)
                       for b in range(k))-B for r in range(4-e)]
            assert min(low) == [0,0,4,6+e,12][k]
            print(f"e={e} k={k} route minima by omission count", *low)


def check(n):
    m, e = divmod(n, 2)
    p, d = profile(spider(n-1))
    arms = [(1,m-1-i,m-1+e+i) for i in range(m-1)]
    full = [profile(spider(*a)) for a in arms]
    gaps = [p-x for x,_ in full]
    tails = [[a-b for a,b in zip(d,t)] for _,t in full]
    for i, t in enumerate(tails):
        for k, loss in enumerate(t, 1):
            assert loss == min(insertion(n,k,i)), (n,i,k,loss)
            if i == 2 and n>=16:
                assert loss == min(insertion(n,k,2)[:2])
    assert gaps[-1] == n*n-9*n+22
    assert 0 < gaps[0] < gaps[1] < min(gaps[2:])
    assert min(gaps[3:-1],default=10**20) > min(gaps[2],gaps[-1])
    if e and n <= 21:
        assert gaps[2] > gaps[-1]
    elif n == 23:
        assert gaps[2] == gaps[-1]
    else:
        assert gaps[2] < gaps[-1]
    inside = [i for i,x in enumerate(gaps[:-1]) if x<=gaps[-1]]
    assert inside == list(range(len(inside)))
    assert all(gaps[i]<gaps[i+1] for i in inside[:-1])
    two = [a-b for a,b in zip(d,profile(spider(1,1,m-2,m-1+e))[1])]
    assert two[:4] == [0,4,6+e,12] or not e
    if n >= 22+3*e:
        assert all(all(a<=b for a,b in zip(tails[2],row)) for row in tails[3:-1])
        assert tails[2][:4] == [0,4+e,4+e,8+2*e]
        assert all(a<=min(2*(k*k//4),2*n-12) for k,a
                   in enumerate(tails[2],1) if k>=5)
    if n in (20,23):
        assert tails[-2][-1]<tails[2][-1]
    if n>=64:
        r = isqrt(n-1)+2
        assert all(gaps[i-1]<gaps[i] for i in range(1,r+1))
        for row in tails[r:-1]:
            for k, loss in enumerate(row,1):
                assert loss >= min(2*(k*k//4),2*n-16)
                assert loss >= min((2*r-1)*(k//2),2*n-16)
    if n < 64:
        print(f"n={n} path={p} fork gap={gaps[-1]} two-step gap={gaps[2]}"
              " offsets matching or beating fork", *inside)


if __name__ == "__main__":
    route_table()
    for n in range(15,101):
        check(n)
    print("All moving-leaf insertion choices compared with direct distances, n=15..100.")
