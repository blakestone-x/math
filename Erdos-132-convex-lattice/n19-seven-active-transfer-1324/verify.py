"""Only coverage bookkeeping; inherited proof checkers are not rerun."""
from collections import Counter
from itertools import product

def route(e,n,z,m):
    if n==18:return 1247
    if z:
        if n==16:return 1261
        assert (e,n,z)==(5,15,1)
        return {3:1267,2:1271,1:1271,0:1275}[m]
    if e==3:
        assert n==17
        return 1312
    if n==17:return {4:1292,5:1276}[e]
    if e==4:
        assert n==16
        return {3:1281,2:1284,1:1296,0:1321}[m]
    assert e==5
    if n==16:return {3:1281,2:1281,1:1291,0:1305}[m]
    assert n==15
    return {4:1288,3:1281,2:1291,1:1305,0:1317}[m]

counts=Counter()
for e,n,z in product(range(6),range(25),range(8)):
    c=7-z
    if not 20-e<=n<=2*c+4:continue
    assert 0<=z<=1 and 2<=e<=5
    # n=12-t+j with m<=t, j<=c
    for m in range(12+c-n+1):
        counts[route(e,n,z,m)]+=1
print('branch dependencies by number of coarse (e,n,z,m) cases')
print(sorted(counts.items()))
print('total',sum(counts.values()))

