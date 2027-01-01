# Exact type-II kernel on F_p^(2r) symplectic Block algebras.
from itertools import product,combinations
from collections import Counter
def check(p,r,all_weights=True):
 d=2*r
 G=list(product(range(p),repeat=d));idx={a:i for i,a in enumerate(G)};q=len(G)
 add=[[idx[tuple((a+b)%p for a,b in zip(x,y))] for y in G] for x in G]
 omega=[[sum(x[i]*y[i+r]-x[i+r]*y[i] for i in range(r))%p for y in G] for x in G]
 def rank(t):
  cols=[s for s in range(1,q) if add[s][t]!=0]
  piv={}
  for a,b,c in combinations(range(1,q),3):
   end=add[add[add[a][b]][c]][t]
   if not end:continue
   row={}
   for x,y,z in [(a,b,c),(b,c,a),(c,a,b)]:
    yz=add[y][z]
    if yz==0 or add[yz][t]==0:continue
    row[yz]=(row.get(yz,0)+omega[y][z]*omega[x][add[yz][t]])%p
   row={k:v for k,v in row.items() if v}
   while row:
    k=min(row);v=row[k]
    if k not in piv:
     z=pow(v,-1,p);piv[k]={i:w*z%p for i,w in row.items()};break
    for i,w in piv[k].items():
     u=(row.get(i,0)-v*w)%p
     if u:row[i]=u
     elif i in row:del row[i]
   if len(piv)==len(cols):break
  return len(cols)-len(piv)
 weights=range(q) if all_weights else [0,1]
 dims=[rank(t) for t in weights]
 assert dims==([1]*len(dims) if r==1 else [1]+[0]*(len(dims)-1)),dims
 print('p',p,'symplectic dimension',d,'Lie dimension',q-1,'weights',len(dims),'kernel histogram',dict(Counter(dims)),'PASS',flush=True)
check(3,1)
check(5,1)
check(7,1)
check(3,2,False)
