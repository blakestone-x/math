from math import factorial as f,lcm
from itertools import combinations

for typ,Q in [('F',6),('J',10)]:
    L=lcm(*range(1,Q+1))
    D=f(Q if typ=='F' else Q-1)
    def val(n):
        if typ=='F':
            return sum((q-1)*(D//f(q))*(n%q) for q in range(2,Q+1))
        return sum((D//f(q-1))*(n%q) for q in range(2,Q+1))
    counter={}
    vals=[val(n) for n in range(L)]
    for i,j in combinations(range(L),2):
        if abs(vals[i]-vals[j])>(Q if typ=='F' else 1):continue
        x,y=(i,j) if (j-i)%L<=2 else (j,i)
        h=(y-x)%L
        if typ=='F':
            assert h in (1,2) and vals[y]-vals[x]==-h
        else:
            assert h==1 and vals[y]-vals[x]==1 and y%2==1
            assert all(y%q==0 for q in range(3,Q+1,2))
        counter[h]=counter.get(h,0)+1
    assert counter == ({1:16,2:6} if typ=='F' else {1:4})
    print(typ,Q,L,counter)
