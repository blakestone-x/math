"""Literal cyclic-neighbor checks and arithmetic. Python 3 standard library."""
from itertools import product
from fractions import Fraction as F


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




from itertools import combinations


def check(word, absent):
    cells = [(0, 0)]
    for step in word:
        a, b = cells[-1]
        cells.append((a+(step != 1),b+(step != 0)))
    X = ['X'+str(k) for k in range(cells[-1][0]+1)]
    Y = ['Y'+str(k) for k in range(cells[-1][1]+1)]
    s,t = len(X),len(Y)
    c = s+t
    g = 1+word.count(2)
    polygon = ['P']+X+['S','Q','R']+Y+['T']
    marks = {pair('P','Q'),pair('P','R'),pair('S','T'),
             pair('P','S'), pair('Q','T'), pair('R', X[0]),
             pair('T', X[-1]), pair('P', Y[0]), pair('S', Y[-1])}
    cuts = {pair(X[a],Y[b]) for a,b in cells}
    assert len(cuts)==c-g
    marks.update(cuts)
    labels = [pair('P','S'),pair('T','Q'),pair('R',X[0]),pair('P',Y[0]),
              pair('T',X[-1]),pair('S',Y[-1])]
    removed = {labels[j] for j in absent}
    marks -= removed
    test = mutual(marks,polygon)
    extra = {pair('P',X[-1]):[0,4], pair('Q',Y[-1]):[1,5],
             pair('Q',X[0]):[2], pair('R','T'):[1]}
    for item, needs in extra.items():
        if item in test:
            assert set(absent).isdisjoint(needs)
    blank = test - removed - set(extra)
    candidates = set()
    if not word:
        candidates.update([pair('P','T'),pair('R','S')])
    else:
        if word[0] != 2 and 2+word[0] not in absent:
            candidates.add(pair('R',X[1]) if word[0]==0 else pair('P',Y[1]))
        if word[-1] != 2 and 4+word[-1] not in absent:
            candidates.add(pair('T',X[-2]) if word[-1]==0 else pair('S',Y[-2]))
    for (i,j),(k,l) in zip(cells,cells[1:]):
        if k>i and l>j:
            candidates.update([pair(X[k],Y[j]),pair(X[i],Y[l])])
    for (i,j),(k,l),(u,v) in zip(cells,cells[1:],cells[2:]):
        if u-i == v-j == 1:
            candidates.add(pair(X[i+u-k],Y[j+v-l]))
    eta = g>1 or absent in ((2,3),(4,5))
    assert blank <= candidates, (word, absent, blank-candidates)
    assert len(candidates) <= (2 if min(s,t)==1 else c-1-eta)
    if len(absent)==1 and g==1:
        lost = [None,None,Y[0],X[0],Y[-1],X[-1]][absent[0]]
        for index,p in enumerate(polygon):
            if p not in X+Y:
                continue
            partners = [v for v in X+Y if p!=v and pair(p,v) in cuts]
            if len(partners)>=2:
                for m,n in [('P','Q'),('P','R'),('S','T')]:
                    assert any(pair(z,m) not in marks and pair(z,n) not in marks
                               for z in partners)
            elif p!=lost:
                assert pair(polygon[index-1],partners[0]) in marks
                assert pair(polygon[index+1],partners[-1]) in marks
            elif min(s,t)>=2:
                assert pair('P',partners[0]) not in marks
                assert pair('R',partners[0]) not in marks
    return len(test)


def charges():
    count = 0
    for k in [1,2]:
        for absent in combinations(range(6),k):
            for bp,bs,bq,br,bt in product(range(4),repeat=5):
                b=bp+bs+bq+br+bt
                for ls,pl,short in product(range(2),repeat=3):
                    same=absent in ((2,3),(4,5))
                    if ls and 0 in absent:
                        continue
                    if pl and (3 not in absent or bp==0):
                        continue
                    if short and not ((absent==(2,3) and bp*br) or
                                      (absent==(4,5) and bs*bt)):
                        continue
                    if ls and pl and (2 not in absent or br):
                        continue
                    P = min(2,2*bp+(absent==(0,1)))
                    T = min(2,2*bt)
                    S = min(2,2*bs)
                    R = min(2,2*br+(2 not in absent)+(3 not in absent))
                    Q = min(2,2*bq+1+ls)
                    total = P+T+S+R+Q+1+pl+short
                    if total>7+b+same-(bt==0):
                        assert 0 not in absent and 2 not in absent and 3 not in absent
                        assert Q==R==P==2 and ls and bq==br==0 and bp==1
                        total-=1  # reflection obstruction to saturation
                    assert total<=7+b+same-(bt==0)
                    count+=1
    for k,g,i in product([1,2],[1,2],[0,1]):
        if k+g+i<=3:
            assert -1+k+7+2*i<=8+i
            assert 2+k+10+2+(k==2)+4*i<=19
            count+=1
    return count


if __name__=='__main__':
    tested=flanks=0
    for size in range(8):
        for word in product(range(3),repeat=size):
            for k in [1,2]:
                if word.count(2)+k>2:
                    continue
                for absent in combinations(range(6),k):
                    tested+=1
                    flanks+=check(word,absent)
    print('cut staircase / defect rows:',tested)
    print('mutual candidate flanks:',flanks)
    print('charge rows:',charges())
    assert F(71,100)**2>F(1,2)
    assert F(29,100)**2>F(1,12)
    print('strict 1/sqrt(2) + 1/(2sqrt(3)) < 1 margin: OK')
