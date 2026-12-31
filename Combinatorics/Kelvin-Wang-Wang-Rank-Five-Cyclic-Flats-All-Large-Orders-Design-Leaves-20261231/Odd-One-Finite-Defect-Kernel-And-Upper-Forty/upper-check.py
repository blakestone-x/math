from collections import Counter
from itertools import combinations
from math import comb
words="0123 0124 0134 0135 0136 0145 0146 0234 0235 0236 0245 0246 1236 1246 1346 1356 1456 2346 2356 2456".split()
L=[tuple(map(int,w)) for w in words]
assert len(L)==len(set(L))==20
for k,mod in [(1,4),(2,3),(3,2)]:
    d=Counter(s for e in L for s in combinations(e,k))
    if k==2:
        assert len(d)==21 and all(x>=4 and (x-4)%3==0 for x in d.values())
    else:assert all(x%mod==0 for x in d.values())
    print(k,Counter(d.values()))
print("n,j,s,u")
table=[]
for n in range(1,241,6):
    C=comb(n,2); lam=2*C//3; d=(comb(n,4)-lam)%5
    u,j,s=min((6*j+2*s,j,s) for j in range(40) for s in range(100) if s!=1 and (C-21*j+3*s)%24==0 and (6*j+2*s-d)%5==0)
    assert u<=40 and j<=3 and s<=20
    table.append((n,j,s,u))
    print(n,j,s,u,sep=',')
assert len(table)==40 and max(u for _,_,_,u in table)==40
print('PASS all 40 representatives; maximum upper bound 40')
