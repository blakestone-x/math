"""Literal cyclic-neighbor checks and arithmetic. Python 3 standard library."""
from itertools import product


def pair(a, b):
    assert a != b
    return tuple(sorted((a, b)))


def mutual(marks, polygon):
    limits = {}
    for j, pin in enumerate(polygon):
        line = polygon[j+1:]+polygon[:j]
        used = [h for h, v in enumerate(line) if pair(pin, v) in marks]
        lo, hi = min(used), max(used)
        assert used == list(range(lo, hi+1))
        assert 0 < lo and hi < len(line)-1
        limits[pin] = {line[lo-1], line[hi+1]}
    return {pair(a, b) for a in polygon for b in limits[a]
            if a in limits[b]}


def check(word, miss):
    cells = [(0, 0)]
    for step in word:
        u, v = cells[-1]
        cells.append((u+(step != 1), v+(step != 0)))
    X = ['X'+str(a) for a in range(cells[-1][0]+1)]
    Y = ['Y'+str(b) for b in range(cells[-1][1]+1)]
    s, t = len(X), len(Y)
    polygon = ['P']+X+['R','Q']+Y+['T']
    g = 1+word.count(2)
    corners = [pair('P','R'), pair('Q',X[0]), pair('T',X[-1]),
               pair('P',Y[0]), pair('R',Y[-1])]
    present = set(corners)
    if miss >= 0:
        present.remove(corners[miss])
    marks = {pair('P','Q'), pair('R','T'), pair('Q','T')} | present
    cuts = {pair(X[a],Y[b]) for a,b in cells}
    assert len(cuts) == s+t-g
    marks.update(cuts)
    test = mutual(marks, polygon)
    assert not any(a[0] == b[0] for a,b in test)
    if g == 1:
        r = int(bool(word)) + sum(a != b for a,b in zip(word,word[1:]))
        hubs = {p for p in X+Y if sum(p in e for e in cuts)>=2}
        assert len(hubs) == r
        for i, p in enumerate(polygon):
            if p in X+Y and p not in hubs:
                [q] = [b if a == p else a for a,b in cuts if p in (a,b)]
                if miss == -1:
                    assert pair(polygon[i-1],q) in marks
                    assert pair(polygon[i+1],q) in marks
        if min(s,t) <= 2:
            assert r <= 2*min(s,t)-1
        if miss == -1 and min(s,t)>=3:
            for a,b in [pair('P','Q'),pair('R','T'),pair('Q','T')]:
                for p in hubs | (set('PRQT') - {a,b}):
                    if pair(p,a) in (pair('P','Q'),pair('R','T'),pair('Q','T')):
                        continue
                    if pair(p,b) in (pair('P','Q'),pair('R','T'),pair('Q','T')):
                        continue
                    assert any(p!=q and pair(p,q) in marks and
                               pair(q,a) not in marks and
                               pair(q,b) not in marks for q in X+Y)
    if min(s,t) == 1:
        assert all(a in 'PRQT' or b in 'PRQT' for a,b in test)
        return len(test)
    # A direct from-cells candidate list: missing corners, end steps,
    # marked side charges and possible missing contacts.
    base = set()
    for (i,j), (k,l) in zip(cells,cells[1:]):
        if k>i and l>j:
            base.update([pair(X[k],Y[j]),pair(X[i],Y[l])])
    for (i,j), (k,l), (u,v) in zip(cells,cells[1:],cells[2:]):
        if u-i == 1 and v-j == 1:
            base.add(pair(X[i+u-k],Y[j+v-l]))
    if word[0] == 0 and miss != 1:
        base.add(pair('Q',X[1]))
    if word[0] == 1 and miss != 3:
        base.add(pair('P',Y[1]))
    if word[-1] == 0 and miss != 2:
        base.add(pair('T',X[-2]))
    if word[-1] == 1 and miss != 4:
        base.add(pair('R',Y[-2]))
    if g == 1:
        assert len(base)<=r+1<=s+t-1
    else:
        assert len(base)<=s+t-2
    rows = [('P','T',Y[0]),('T','P',X[-1]),
            ('R','Q',Y[-1]),('Q','R',X[0])]
    slots = {pair(p,v) for a,p,v in rows if pair(a,v) in marks}
    assert len(slots) == 4-(miss > 0)
    assert test <= base | slots | (set(corners)-present)
    return len(test)


def ledger():
    num = 0
    for g, i, k, j in product((1,2),range(2),range(2),(1,2)):
        if g+i+k>j:
            continue
        for h in (range(5) if k else [-1]):
            m = int(h in [1,2])
            for jp, jr in product(range(2),repeat=2):
                if jp+jr != j:
                    continue
                potential = [jp*(h!=1),0,jr*(h!=2),0]
                assert sum(potential)==j-m
                for single in product(range(4),repeat=4):
                    slots = sum(min(2,1+b+t) for b,t in zip(single,potential))
                    assert slots <= min(8,4+sum(single)+j-m)
                    assert -1+k+slots+m+2*i <= 4+sum(single)+j+i
                    num += 1
    assert 4+8+7 == 19 and 8+2+4+5 == 19 and 8+3+4+1 == 16
    return num


def signs():
    # If z=d^2 then (2+2z-z^2)^2 - 4(1+z) = z(4-4z^2+z^3).
    u = [2,2,-1]
    coeff = [sum(x*y for i,x in enumerate(u) for j,y in enumerate(u) if i+j==k)
             -4*(k<2) for k in range(5)]
    assert coeff == [0,4,0,-4,1]  # >0 from 4(1-z^2) + z^3
    # With w=D-1>0: 4D^2-1-(D+1)=1+7w+4w^2.
    assert (4-1-2,8-1,4)==(1,7,4)
    print('strict angular and projection polynomials: OK')


if __name__ == '__main__':
    num = total = 0
    for k in range(11):
        for word in product((0,1),repeat=k):
            for h in range(-1,5):
                total += check(word,h)
                num += 1
            for j in range(k+1):
                total += check(word[:j]+(2,)+word[j:],-1)
                num += 1
    print('cut/mark inventories:',num)
    print('mutual flanks:',total)
    print('charge ledgers:',ledger())
    signs()
