"""Independent cyclic orders and both orientation/adjacency tests."""
from itertools import combinations, permutations
D={frozenset(t) for t in ('PU','UX','UQ','QV','AB','CD')}
letters='PXQUVABCD'
def cross(p,q):
    a,b=sorted(idx[u] for u in p)
    c,d=sorted(idx[u] for u in q)
    return a<c<b<d or c<a<d<b
orders=[]
for r in permutations(letters[1:]):
    word='P'+''.join(r)
    idx={x:i for i,x in enumerate(word)}
    if not all(s&t or cross(s,t) for s,t in combinations(D,2)):continue
    if not (idx['X']<idx['Q']<idx['U']<idx['V']): continue
    orders.append(word)
    assert word.startswith('PXQ') and word[5:7]=='UV'
    assert all(frozenset((word[i],word[i+4])) in D for i in (3,4))
print('Marked orders',len(orders))
def pair(a,b):
    return frozenset((a%8,b%8))
edges={pair(i,i+4) for i in range(4)}|{pair(0,3)}
for i in range(8):
    for k in (1,2):
        assert pair(i+k+1,i+k+5) in edges
        assert not ({pair(i,i+k+1),pair(i+k,i+k+5)}<=edges)
marks=[{pair(j,j+5),pair(j+1,j+4)} for j in range(3)]
assert set.union(*marks)=={pair(j,j+3) for j in range(8)}-{pair(0,3),pair(4,7)}
calls=cases=0
for j in (4,5,6):
    for occ in combinations([0,1,2,4,5,6],j):
        centers=set.union(*(set(pair(x,x+1)) for x in occ))
        if len(centers)>7:continue
        assert 1 in occ or 5 in occ
        banned=set()
        cases+=1
        for k in range(3):
            if k not in occ or k+4 not in occ:continue
            ok=False
            for row in (0,4):
                for shift in (1,-1):
                    if k+row+shift not in occ:continue
                    start=(k+row+(shift<0))
                    B,P,K,F,Q,O=[(start+shift*i)%8 for i in (0,1,2,4,5,6)]
                    assert {pair(P,K),pair(B,P),pair(F,Q)}<={pair(x,x+1) for x in occ}
                    assert edges&{pair(x,y) for x,y in combinations((B,P,K,F,Q,O),2)}=={pair(B,F),pair(P,Q),pair(K,O)}
                    assert {pair(B,Q),pair(P,F)}==marks[k]
                    banned.update(marks[k])
                    ok=True
                    calls+=1
            assert ok
        for e in (5,6):
            if j+10+e>=20:
                assert 7-len(banned)<e
print('Admissible cell subsets:',cases,'oriented local tests:',calls)
