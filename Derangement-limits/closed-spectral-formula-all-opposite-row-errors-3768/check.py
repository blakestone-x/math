from itertools import combinations, combinations_with_replacement, permutations
from math import sqrt

def modes(mark):
    out=[]
    for i,j in combinations(range(len(mark)),2):
        for r in range(2):
            if mark[i][r] and mark[j][r]:
                x=[0,0]
                x[r]=1
                x[1-r]=mark[i][1-r]+mark[j][1-r]
                out.append(mark[:i]+[x]+mark[j+1:])
            if mark[i][1-r] and mark[j][r]:
                x=list(mark[j])
                x[r]=0
                out.append(mark[:i+1]+[x]+mark[j+1:])
    return sorted({(sum(x for x,y in a),sum(y for x,y in a),sum(sqrt(x*y) for x,y in a)) for a in out})

S=(1,1); B=(0,1)
assert modes([S,B,B])==[(1,1,1.0),(1,2,1.0)]
assert modes([B,S,B])==[(0,1,0.0),(0,3,0.0),(1,2,1.0)]
for m in ([S,S,B],[S,B,S],[B,S,S]):
    assert max((u+v+sqrt((u-v)**2+4*b*b))/2 for u,v,b in modes(m))==4
for k in range(2,12):
    assert any((u,v)==(k-1,k) and abs(b-(k-2+sqrt(2)))<1e-12 for u,v,b in modes([S]*k))
print('Exact mode triples for the signed-rate example and checks of the earlier examples passed.')
