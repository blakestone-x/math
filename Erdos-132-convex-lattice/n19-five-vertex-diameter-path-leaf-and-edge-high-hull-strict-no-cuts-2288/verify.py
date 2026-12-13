"""2288: strict no-cut path plus leaf and edge. Use python3 -IB verify.py.

The combinatorics checks readings and consequences, not the interval
proof of 1838 itself. Each four-digit instruction ijab computes the
squared distance ij with base ab. Interval arithmetic and paired-base
completion use the conventions of 2229, with an independent chart list.
"""
from collections import Counter
from itertools import combinations, permutations
from math import isqrt

assert __debug__
V = tuple(range(8))
P = tuple(combinations(V, 2))

def pair(x, y):
    return (x, y) if x < y else (y, x)

def parse(s):
    return {pair(int(a), int(b)) for a,b in s.split()}

def meet(e, f):
    a, b = e
    c, d = f
    return bool(set(e) & set(f)) or a < c < b < d or c < a < d < b

def diagonals(e, f):
    a, b, c, d = sorted(e+f)
    return {(a, c), (b, d)}

D = parse("05 15 25 26 36 47")
M = parse("04 16 35 37 46 57")
CHARTS = (
    ("02 23", True, "2735 0325 0725 5623 6735 0625 4507 3457 2405 1356 1735 1256 0125 1436"),
    ("02 23 56", True, "2735 6735 0325 0625 0725 1356 1735 1256 0125 3467 4537 2436 1436"),
    ("02 56", True, "6735 0625 0746 1356 0357 1735 2705 1256 2356 0125 3467 4537 2405 1436"),
    ("02 23 56", False, "0625 3526 0325 1256 1326 0125 2406 4506 2735 6735 0725 3426 1426 1725"),
)
Q = 1 << 40
ONE = Q, Q
ZERO = 0, 0
LOW = Q // 16384, Q


class Empty(Exception):
    """An impossibility in the current box or in the current double test."""


def cut(a, b):
    l = max(a[0], b[0])
    h = min(a[1], b[1])
    if l > h:
        raise Empty
    return l, h


def add(a, b):
    return a[0]+b[0], a[1]+b[1]


def sub(a, b):
    return a[0]-b[1], a[1]-b[0]


def mul(a, b):
    v = a[0]*b[0], a[0]*b[1], a[1]*b[0], a[1]*b[1]
    return min(v)//Q, -((-max(v))//Q)


def div(a, b):
    assert b[0] > 0
    v = [x*Q//y for x in a for y in b]
    w = [-((-x*Q)//y) for x in a for y in b]
    return min(v), max(w)


def by(a, k):
    assert k > 0
    return a[0]//k, -((-a[1])//k)


def sq(a):
    x, y = a
    l = 0 if x <= 0 <= y else min(x*x, y*y)//Q
    return l, -(-max(x*x, y*y)//Q)


def root(a):
    if a[1] < 0:
        raise Empty
    return isqrt(max(0, a[0])*Q), 1+isqrt(a[1]*Q)


def palette(values):
    last, count = 0, 0
    for l, h in sorted(values, key=lambda t: t[1]):
        assert 0 < l <= h
        if l > last:
            count += 1
            last = h
            if count > 7:
                raise Empty



def subsets(edges):
    for k in range(len(edges)+1):
        for row in combinations(sorted(edges),k):
            yield set(row)


def reduction(label):
    if label == "C":
        diam = parse("04 14 15 16 26 37")
        possible = parse("03 05 25 27 36 47")
        hidden, pivot = 5, 1
        block = parse("01 12 46")
        readings = ("432076","076432","234670","670234")
        induced = parse("04 26 37")
    else:
        diam, possible = D, M
        hidden, pivot = 1, 5
        block = parse("02 23 56")
        readings = ("345670","670345","076543","543076",
                    "234567","567234","654327")
        induced = parse("05 36 47")
    corners = set(sum(tuple(induced),()))
    assert {e for e in diam if set(e)<=corners} == induced and len(corners)==6
    orders = set()
    for perm in permutations(V[1:]):
        t = (0,) + perm
        lines = [pair(t.index(x),t.index(y)) for x,y in diam]
        if all(meet(e,f) for e,f in combinations(lines,2)):
            orders.add(t)
    # Generate the expected orders by swapping the edge ends, swapping the
    # sibling leaves when present, reversing, then starting the list at 0.
    expected = set()
    for a,b in ((0,0),(0,1),(1,0),(1,1)):
        if label == "C" and b:
            continue
        t = list(V)
        if a:
            x,y = ((3,7) if label=="C" else (4,7))
            t[x],t[y] = t[y],t[x]
        if b:
            t[0],t[1] = t[1],t[0]
        for z in (t,t[::-1]):
            j = z.index(0)
            expected.add(tuple(z[j:]+z[:j]))
    assert orders == expected
    assert possible == {e for e in P if e not in diam and
                        all(meet(e,f) or diagonals(e,f)<=diam for f in diam)}
    nb = {v:{u for u in V if pair(v,u) in diam} for v in V}
    assert sorted(nb[pivot],key=lambda v:(v-pivot)%8)[1] == hidden
    W = [v for v in V if v!=hidden]
    gaps = {pair(a,b) for a,b in zip(W,W[1:]+W[:1])}
    assert not gaps & (possible|diam)
    assert {e for e in gaps if nb[e[0]] & nb[e[1]]} == block
    ordinary = gaps-block
    rules = []
    for word in readings:
        t = tuple(map(int,word))
        U,P0,K,F,R,O = t
        assert len(set(t)) == 6
        assert sum((t[(j+1)%6]-t[j])%8 for j in range(6)) in (8,40)
        assert {pair(U,F),pair(P0,R),pair(K,O)} <= diam
        needed = {pair(U,P0),pair(F,R),pair(P0,K)}
        banned = {pair(U,R),pair(P0,F)}-diam
        assert len(needed)==3 and needed <= gaps and banned and banned <= possible
        rules.append((needed,banned))
    data = Counter()
    for marks in subsets(possible):
        for occupied in subsets(gaps):
            if any(e<=occupied and f & marks for e,f in rules):
                continue
            for i in range(1,12-len(occupied)):
                if len(marks)+11-i+len(occupied)<20:
                    continue
                assert i<=2
                if label=="C":
                    data[i]+=1
                    if i==2:
                        assert marks==possible and len(ordinary & occupied)==2
                else:
                    assert i==1
                    key = (' '.join(str(x)+str(y) for x,y in sorted(block & occupied)),
                           (3,5) in marks)
                    assert marks == (M if key[1] else M-{(3,5)})
                    data[key]+=1
    if label=="C":
        assert parse("04 15 26 37")<=diam
        cycles = ("036140", "037250", "147261")
        for w in cycles:
            assert len(w)==6 and w[0]==w[-1] and len(set(w))==5
            assert all(pair(int(a),int(b)) in diam|possible for a,b in zip(w,w[1:]))
        assert not set.intersection(*(set(w) for w in cycles))
    else:
        assert set(data)=={(sel,marked) for sel,marked,seq in CHARTS}
    print(label, "orders",len(orders),"readings",len(readings),
          "masks",sorted(data.items()))


def root_area(t, x, y):
    if x[1] > y[1]:
        x,y = y,x
    v = mul(t,x)
    return root(sub((4*v[0],4*v[1]),sq(add(t,sub(x,y)))))

def quad(t,x,y,u,v,cross):
    a = sub(sub(x,y), sub(u,v))
    b = root_area(t,x,y)
    c = root_area(t,u,v)
    s = add(b,c) if cross else sub(b,c)
    return div(add(sq(a),sq(s)),(4*t[0],4*t[1]))

def plan(chart):
    sel, marked, seq = chart
    seams = parse(sel)
    marks = M if marked else M-{(3,5)}
    high = D|marks
    known = high|seams
    rules = []
    for word in seq.split():
        i,j,a,b = map(int,word)
        e = (i,j)
        base = (a,b)
        inputs = (base,pair(i,a),pair(i,b),pair(j,a),pair(j,b))
        assert e in P and base in P and len(set(word)) == 4
        assert e not in known and set(inputs) <= known
        rules.append((e,inputs,meet(e,base)))
        known.add(e)
    assert known == set(P)
    return seams,marks,rules

def box(data,p,z):
    sel,marks,rules = data
    t = add(ONE,p)
    x = sq(z)
    shift = div(p,add(root(sub(t,by(x,4))),root(sub(ONE,by(x,4)))))
    m = cut(sq(shift), LOW)
    low = m[0],Q
    table = {e:t for e in D}
    table.update({e:ONE for e in marks})
    table.update({e:cut(x,low) for e in sel})
    for e,inputs,cross in rules:
        table[e] = cut(quad(*(table[v] for v in inputs),cross),low)
    values = [m]+[table[e] for e in P if e not in D|marks]
    palette(values)
    ratio = div(shift,root(sub(t,by(x,4))))
    for a,b in sel:
        r, = [u for u in V if pair(a,u) in D and pair(b,u) in D]
        for v in V:
            if v in (a,b,r):continue
            d = table[pair(v,r)]
            mid = by(add(table[pair(a,v)],table[pair(b,v)]),2)
            values.append(cut(add(add(d,m),mul(ratio,sub(mid,add(d,t)))),low))
    palette(values)

def check_chart(chart):
    data = plan(chart)
    calls = Counter()
    def rec(p,z,depth):
        calls[depth] += 1
        try:
            box(data,p,z)
        except Empty:
            return
        if depth >= 20:
            raise AssertionError(('open',p,z))
        pm = (p[0]+p[1])//2
        zm = (z[0]+z[1])//2
        for a in ((p[0],pm),(pm,p[1])):
            for b in ((z[0],zm),(zm,z[1])):
                rec(a,b,depth+1)
    rec((Q//75,(Q+2)//3),(Q//128,Q),0)
    return sum(calls.values()),max(calls)

if __name__ == "__main__":
    reduction("C")
    reduction("S")
    total = depth = 0
    for chart in CHARTS:
        n,d = check_chart(chart)
        print("seams",chart[0],"marked35",chart[1],"known",28,
              "visits",n,"depth",d)
        total += n
        depth = max(d,depth)
    print("total_visits",total,"max_depth",depth,"open",0)
