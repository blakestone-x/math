"""All necessary unit-list and third-distance tests for the graph of 2304."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from math import comb

if not __debug__:
    raise RuntimeError("enable assertions")

# Trigonometric margins for two opposite receivers.
assert 4 < 3 * F(1155,1000)**2
assert F(2,3) > F(816,1000)**2 and F(1,3) > F(577,1000)**2
assert (2-F(518,1000)**2)**2 < 3  # 2 sin(pi/12)=sqrt(2-sqrt(3))
assert 518 * 2155 * 100 < 82 * 1393 * 1000

def insert(graph,x,y):
    graph[x] |= 1 << y
    graph[y] |= 1 << x

def layouts(r,c,word):
    # Original labels: 0 intermediate leaf, 1-5 path, 6-7 edge.
    # C labels 8,...,h-1 in birth order, then 9-c singles, then J56,J47.
    h = 8+c
    X,Y = [8],[9]
    pairs = [(8,9)]
    for v in range(10,h):
        (X if word & (1 << (v-10)) else Y).append(v)
        pairs.append((X[-1],Y[-1]))
    H = [1,3,5,6]+X+[2,4,7]+Y
    H.insert(H.index(r+1),0)
    prev = {x:H[j-1] for j,x in enumerate(H)}
    succ = {y:x for x,y in prev.items()}
    mate = [0]*8
    high = [0]*19
    for x,y in [(1,2),(2,3),(3,4),(4,5),(6,7),(0,r)]:
        insert(mate,x,y)
        insert(high,x,y)
    pairs.extend({2:[(0,4),(2,5)],3:[(1,0),(0,5)],4:[(1,4),(2,0)]}[r])
    pairs.extend([(4,6),(5,7),(6,Y[0]),(2,Y[-1]),(7,X[0]),(1,X[-1])])
    for x,y in pairs:
        insert(high,x,y)
    for x in H:
        assert not high[x] & (1 << prev[x])
        assert sum(bool(high[x] & (1 << y)) and not high[x] & (1 << prev[y])
                   for y in H) == 1

    # Extensions at original active vertices, including 0.
    ends = []
    for v in range(8):
        j = H.index(v)
        others = H[j+1:] + H[:j]
        ix = [k for k,u in enumerate(others) if mate[v] >> u & 1]
        a,b = min(ix),max(ix)
        assert b-a+1 == len(ix)
        pre = [u for u in others[:a] if high[v] >> u & 1]
        post = [u for u in others[b+1:] if high[v] >> u & 1]
        assert len(pre) <= 1 and len(post) <= 1
        for side,end in ((pre,prev[v]),(post,succ[v])):
            for u in side:
                assert ((u < 8 and mate[u] >> end & 1)
                        or (u >= 8 and end >= 8 and high[u] >> end & 1))
        if v in (4,5):
            post.insert(0,22-v)
        if v in (6,7):
            pre.append(11+v)
        ends.append((pre,post))

    # Flank sets at H targets, without and with permission to skip 0.
    strict = [(1 << succ[y]) | (1 << prev[y]) for y in range(h)]
    skip = strict.copy()
    skip[succ[0]] |= 1 << prev[0]
    skip[prev[0]] |= 1 << succ[0]

    for src in combinations_with_replacement(range(1,8),9-c):
        G = high.copy()
        singles = [[] for _ in range(8)]
        for z,v in enumerate(src,h):
            singles[v].append(z)
        rows = [l+s+t for (l,t),s in zip(ends,singles)]
        for v,row in enumerate(rows):
            for u in row:
                insert(G,v,u)
        assert all(G) and sum(m.bit_count() for m in G) == 2*(6+20)
        for z in range(h,19):
            assert G[z].bit_count() == (1 if z<17 else 2)

        # Directed allowable d-targets at each pin.
        opts = []
        for x in range(19):
            allowed = ((1 << 19)-1) ^ G[x] ^ (1 << x)
            for y in H:
                if not ((strict[y] if x<8 else skip[y]) & G[x]):
                    allowed &= ~(1 << y)
            opts.append(allowed)

        # For each occurrence of y: must be first or last after erasing
        # entries high to the other endpoint z. Do not erase z itself.
        for v,row in enumerate(rows):
            left,right = 0,G[v]^mate[v]
            for y in row:
                right ^= 1 << y
                test = opts[y]
                while test:
                    bit = test & -test
                    z = bit.bit_length()-1
                    test -= bit
                    first = not left & ~G[z] and z != succ[v]
                    last = not right & ~G[z] and z != prev[v]
                    if not (first or last):
                        opts[y] &= ~bit
                left |= 1 << y
            assert not right

        possible = [(x,y) for x,y in combinations(range(19),2)
                    if opts[x]>>y & opts[y]>>x & 1
                    and not (h <= x < 17 and h <= y)]
        yield G,possible

def opposite(r,G,R,receivers):
    return all(any((G[x] >> u & 1) and (0,x) in R and (v,x) in R
                   for x in receivers)
               for u,v in [(r-1,r+1),(r+1,r-1)])

total = 0
print("c, layouts, largest bound, #20, #21, tested twenty-subsets by exclusion")
for c in range(2,10):
    hist, reasons = Counter(), Counter()
    for r in (2,3,4):
        for word in range(1 << (c-2)):
            for G,possible in layouts(r,c,word):
                hist[len(possible)] += 1
                assert len(possible) <= 20+(c==2)
                for T in combinations(possible,20):
                    R = set(T)
                    if c>2:
                        assert opposite(r,G,R,range(8+c,17))
                        reasons["single"] += 1
                    elif opposite(r,G,R,range(8,19)):
                        reasons["opposite"] += 1
                    else:
                        assert {(1,6),(2,7),(17,18)} <= R
                        reasons["ratios"] += 1
    number = sum(hist.values())
    assert number == 3*(1 << (c-2))*comb(15-c,6)
    assert sum(reasons.values()) == hist[20]+21*hist[21]
    print(c,number,max(hist),hist[20],hist[21],sorted(reasons.items()))
    total += number
assert total == 29724
print("all",total,"layouts closed")
