from itertools import product, combinations
from math import prod
trees=orients=0
for n in range(2,9):
 for p0 in product(*(range(i) for i in range(1,n))):
    par=[-1,*p0]
    kids=[[] for _ in range(n)]
    for i in range(1,n): kids[par[i]].append(i)
    F=set()
    for i in range(n):
      if len(kids[i])>=2:
       while i!=-1: F.add(i); i=par[i]
    sizes=[]
    for i in range(n):
      if i not in F and (par[i] in F or i==0):
       j=i;s=1
       while kids[j]: j=kids[j][0]; s+=1
       sizes.append(s)
    goal={ (min(a,b),v,max(a,b)) for v in range(n) for a,b in combinations(kids[v],2)}
    cnt=0
    for mask in range(1<<(n-1)):
       inc=[[] for _ in range(n)]
       for i in range(1,n):
        if mask>>(i-1)&1:inc[i].append(par[i])
        else:inc[par[i]].append(i)
       got={(min(a,b),v,max(a,b)) for v in range(n) for a,b in combinations(inc[v],2)}
       cnt+=got==goal
       orients+=1
    assert cnt==prod(sizes),(par,cnt,sizes)
    trees+=1
 print(n,trees,orients)

