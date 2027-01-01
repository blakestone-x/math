from itertools import product,combinations
from math import comb
cases=0; pairs=0; ratios=0
for n in range(2,5):
 for d in range(2,5):
  ss=list(product(range(d),repeat=n))
  levels=[[x for x in ss if sum(v!=0 for v in x)==t] for t in range(n+1)]
  N=d**n
  for s in (1,-1):
   for t in (range(n) if s==1 else range(1,n)):
    level=levels[t]
    if len(level)>12: selecteds=[[],level,level[::2],level[1::2]]+[[x] for x in level]
    else: selecteds=[[level[i] for i in range(len(level)) if mask>>i&1] for mask in range(1<<len(level))]
    base=sum((levels[w] for w in range(n+1) if s*(w-t)<0),[])
    for selected in selecteds:
     F=base+selected;k=len(F)
     if not 0<k<N:continue
     m=min(k,N-k);c=1 if t==0 else comb(n-2,t-1)*(d-1)**(t-1)
     assert d*c*n*(n+1)>=m
     ratios+=1
     ds=[[s*(sum(x[i]==0 for x in F)-sum(x[i]==j for x in F)) for j in range(1,d)] for i in range(n)]
     assert min(map(min,ds))>=0
     if t:
      for i,l in combinations(range(n),2):
       for v,w in product(ds[i],ds[l]):
        assert v+w>=2*c
        pairs+=1
     else:assert k==1 and all(v==1 for row in ds for v in row)
     cases+=1
for n,d in product(range(2,101),repeat=2):
 C=2*(n*(d+1))**2; B=C*(n*(d-1)+4)
 K_num=4*C*n*(n+1); M=d+2*C+B
 L_num=B*d*d+4*K_num*M*d+6*K_num*K_num
 assert L_num<=7000*n**8*d**6
 assert 22000*n**10*d**4*d*d>=2*L_num*n*(n+1)
print('PASS',cases,'sets,',pairs,'pair conflicts,',ratios,'cut multiplicity ratios,',99**2,'radius arithmetic checks')

