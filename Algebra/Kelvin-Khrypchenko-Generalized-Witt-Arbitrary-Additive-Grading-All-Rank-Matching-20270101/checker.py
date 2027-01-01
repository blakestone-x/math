# Exact homogeneous matching kernels on W(F_p^m, F_p^m).
from itertools import product,combinations
from collections import Counter
def rank_test(p,m,all_weights=True):
 G=list(product(range(p),repeat=m));gids={a:i for i,a in enumerate(G)}
 Q=len(G);n=Q*m
 add=[[gids[tuple((a+b)%p for a,b in zip(x,y))] for y in G] for x in G]
 B={}
 for a,i,b,j in product(range(Q),range(m),range(Q),range(m)):
  r={}
  r[j]=G[b][i]
  r[i]=(r.get(i,0)-G[a][j])%p
  B[a*m+i,b*m+j]=tuple((add[a][b]*m+k,v) for k,v in r.items() if v)
 pairs=list(combinations(range(n),2));idx={ab:i for i,ab in enumerate(pairs)}
 # rows first/second identity, each output root e_(a+b+c+t) D, m coordinates.
 def ins(row,x,y,u,v):
  if x==y:return
  if x>y:x,y=y,x;v=-v
  k=idx[x,y]*m+u
  row[k]=(row.get(k,0)+v)%p
 def rank_at(t):
  piv={}
  def reduce(row):
   r={k:v%p for k,v in row.items() if v%p}
   while r:
    k=min(r);v=r[k]
    if k not in piv:
     z=pow(v,-1,p);piv[k]={j:w*z%p for j,w in r.items()};return
    for j,w in piv[k].items():
     x=(r.get(j,0)-v*w)%p
     if x:r[j]=x
     elif j in r:del r[j]
  for a,b,c in combinations(range(n),3):
   rows1=[{} for _ in range(m)];rows2=[{} for _ in range(m)]
   for x,y,z in [(a,b,c),(b,c,a),(c,a,b)]:
    xy=add[x//m][y//m]
    out=add[xy][t]
    for w,k in B[x,y]:
     for u in range(m):ins(rows1[u],w,z,u,k)
    for u in range(m):
     for w,k in B[out*m+u,z]:ins(rows2[w%m],x,y,u,k)
   for r in rows1+rows2:reduce(r)
  return len(pairs)*m-len(piv)
 weights=range(Q) if all_weights else [0,1]
 dims=[rank_at(t) for t in weights]
 assert dims[0]==1 and all(d==0 for d in dims[1:]),dims
 print('GF',p,'rank',m,'Lie dimension',n,'weights',len(dims),'matching kernel histogram',dict(Counter(dims)),'PASS',flush=True)
rank_test(3,2)
rank_test(5,2,False)
