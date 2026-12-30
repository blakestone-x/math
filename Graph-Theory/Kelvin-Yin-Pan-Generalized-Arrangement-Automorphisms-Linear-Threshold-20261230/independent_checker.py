from itertools import permutations
from collections import Counter
tot=0
for n,k in [(7,3),(9,4)]:
    V=list(permutations(range(n),k))
    x=tuple(range(k))
    def d(a,b):return sum(i!=j for i,j in zip(a,b))
    for r in range(2,k):
        Nx=[z for z in V if d(x,z)==r]
        vals={}
        for y in V:
            if y==x:continue
            c=sum(d(y,z)==r for z in Nx)
            vals.setdefault(d(x,y),[]).append(c)
        mx=max(vals[1])
        assert len(set(vals[1]))==1
        assert all(max(vals[j])<mx for j in vals if j>1)
        tot+=len(Nx)*(len(V)-1)
        print(n,k,r,len(Nx),{j:(len(v),min(v),max(v)) for j,v in vals.items()})
print("PASS literal membership comparisons",tot)
