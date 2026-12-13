"""Exact multiplicity replay for the finite bridge and checks on the proof split.

Input classifications are not proved by this script.
"""
from collections import Counter
from itertools import combinations, product

def regular(k, center=False):
    counts = Counter()
    for i, j in combinations(range(k), 2):
        counts[min(j-i,k+i-j)] += 1
    if center:
        assert k%6 == 0
        counts[k//6] += k
    return tuple(counts[key] for key in sorted(counts))

def norm(x,y):
    return x*x+x*y+y*y

def lattice(points):
    counts = Counter(norm(x-u,y-v) for (x,y),(u,v) in combinations(points,2))
    assert min(counts)>0
    return tuple(counts[key] for key in sorted(counts))

def triangles():
    # Pairs (a,b) represent a+b sqrt(3).
    def mul(x,y):
        a,b=x
        c,d=y
        return (a*c+3*b*d,a*d+b*c)
    def add(*terms):
        return tuple(map(sum,zip(*terms)))
    sites=list(product([(1,0),(1,1),(-2,-1)],range(3)))
    counts=Counter()
    for (r,i),(s,j) in combinations(sites,2):
        coefficient=(-2 if i==j else 1)
        prod=mul(r,s)
        sq=add(mul(r,r),mul(s,s),tuple(coefficient*u for u in prod))
        counts[sq]+=1
    # The coefficients are increasing componentwise: no real comparison.
    ordered=[(3,0),(6,3),(12,6),(21,12)]
    assert set(ordered)==set(counts)
    return tuple(counts[k] for k in ordered)

def verify():
    # (sqrt(3)-1)^2 > 1/2 iff 7 > 4 sqrt(3).
    assert 7**2 > 4**2*3
    print('radius overlap: strict')
    T1={(0,0),(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1),(1,1),(-1,2)}
    T2={(0,0),(1,0),(0,1),(-1,1),(1,-1),(1,1),(-1,0),(2,-1),(0,2)}
    U={(x,y) for x,y in product(range(5),repeat=2) if x+y<=4}-{(0,0),(4,0),(0,4)}
    # The norm is at least 3/4 times either squared coordinate.
    H={(x,y) for x,y in product(range(-2,3),repeat=2) if norm(x,y) in (0,1,3)}
    computed={5:[regular(5)],7:[regular(7),regular(6,True)],
              9:[regular(9),lattice(T1),lattice(T2),triangles()],
              11:[regular(11)]+[lattice(U-{pt}) for pt in [(0,1),(0,2),(1,1)]],
              12:[lattice(U)],13:[regular(13),regular(12,True),lattice(H)]}
    expected={5:[(5,5)],7:[(7,7,7),(12,6,3)],
              9:[(9,9,9,9),(16,9,7,4),(15,9,6,6),(6,18,6,6)],
              11:[(11,11,11,11,11),(21,13,10,9,2),(20,12,10,10,3),(18,12,10,12,3)],
              12:[(24,15,12,12,3)],
              13:[(13,13,13,13,13,13),(12,24,12,12,12,6),(24,18,15,12,6,3)]}
    assert computed == expected
    imported = {5:1,7:2,9:4,11:4,12:1,13:3}
    total=0
    for n in range(5,14):
        budget=1+(n*(n-1)//2-2)//(n+1)
        assert budget==(n-1)//2
        rows=computed.get(n,[])
        if not rows:
            assert n in (6,8,10) and {2:5,3:7,4:9}[budget]<n
        else:
            assert len(rows)==len(set(rows))==imported[n]
        print('n, length budget, spectra:',n,budget,rows)
        for row in rows:
            assert len(row)==budget and sum(row)==n*(n-1)//2
            assert min(row)>0 and sum(count<=n for count in row)>=2
            total+=sum(row)
    print('models, pairs:',sum(imported.values()),total)
    print('PASS (given the imported classifications)')

if __name__=='__main__':
    verify()
