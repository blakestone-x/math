"""Cyclic-order and unit-mark checks for a five-vertex path plus two edges."""
from itertools import combinations, permutations
D={frozenset(t) for t in ('PU','UQ','QV','VR','AB','CD')}
letters='PUQVRABCD'
def cross(p,q):
    a,b=sorted(idx[u] for u in p)
    c,d=sorted(idx[u] for u in q)
    return a<c<b<d or c<a<d<b
orders=[]
for r in permutations(letters[1:]):
    word='P'+''.join(r)
    idx={x:i for i,x in enumerate(word)}
    if not all(s&t or cross(s,t) for s,t in combinations(D,2)):continue
    if idx['R']>idx['V']:continue
    orders.append(word)
    assert word.startswith('PQR') and word[5:7]=='UV'
    assert all(frozenset((word[i],word[i+4])) in D for i in [3,4])
    for y in 'PRABCD':
        t=frozenset(('Q',y))
        for s in D:
            if s&t or cross(s,t):continue
            a,b,c,d=sorted(s|t,key=idx.get)
            if frozenset((a,c)) not in D or frozenset((b,d)) not in D:
                break
        else:raise AssertionError((word,y))
    assert len([s for s in D if 'Q' not in s])==4
print('Oriented orders:',sorted(orders))
print('Excluded Q marks:',6*len(orders))
for e in (5,6,7):
    for j in range(11):
        if e+10+j<20:continue
        assert (e==5 and j>3) or (e in (6,7) and j>=3)
print('All three octagon transfers pass')
