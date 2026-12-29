from itertools import combinations,product
from collections import defaultdict
def arrival(n, appearances):
 D=[[None]*n for i in range(n)]
 sets=[{i} for i in range(n)]
 for i in range(n):D[i][i]=0
 for t,edges in sorted(appearances.items()):
  nxt=[set(s) for s in sets]
  for i,j in edges:
   for h,s in enumerate(sets):
    if i in s:nxt[h].add(j)
    if j in s:nxt[h].add(i)
  for h in range(n):
   for j in nxt[h]-sets[h]:D[h][j]=t
  sets=nxt
 return D
def test(v,clauses,truth,K,r):
 L=list(range(2*v)); C=list(range(2*v,2*v+len(clauses)));T=2*v+len(clauses);B=T+1;m=B+1;n=m+2*(K-1)+r
 S=defaultdict(set);add=lambda t,i,j:S[t].add(tuple(sorted((i,j))))
 for x in range(v):add(1,2*x,2*x+1)
 add(1,T,B)
 for i,j in combinations(L,2):
  if i//2!=j//2:add(2,i,j)
 for c,ls in zip(C,clauses):
  for l in ls:add(2,c,l)
 for x in range(v):
  tt=2*x+truth[x];ff=tt^1
  add(2,T,ff);add(2,B,tt);add(3,T,tt)
 for i,j in combinations(range(m),2):
  if all((i,j) not in S[t] for t in (1,2,3)):add(4,i,j)
 D0=[[0 if i==j else 4 for j in range(m)]for i in range(m)]
 for c,ls in zip(C,clauses):
  D0[c][T]=3
  for l in ls:D0[c][l]=D0[l][c]=D0[l^1][c]=2
 for x in range(v):D0[2*x][2*x+1]=D0[2*x+1][2*x]=1
 for l in L:
  for u in (T,B):D0[l][u]=D0[u][l]=2
 for l,q in combinations(L,2):
  if l//2!=q//2:D0[l][q]=D0[q][l]=2
 D0[T][B]=D0[B][T]=1
 assert arrival(m,S)==D0
 for j in range(1,K):
  a=m+2*(j-1);b=a+1;t=4+3*j
  add(t-1,a,T)
  for l in L:add(t-1,b,l);add(t,T,l)
 D=arrival(n,S)
 for j in range(1,K):
  a=m+2*(j-1);b=a+1;t=4+3*j
  assert [i for i in range(n) if D[a][i] is not None and D[a][i]<t]==[T,a]
  assert D[b][a] is None
  for l in L:assert D[a][l]==t and D[b][l]==t-1
 U=max(S)+1
 for i,j in combinations(range(n),2):
  if D[i][j] is None or D[j][i] is None:add(U,i,j)
 Df=[[U if x is None else x for x in row] for row in D]
 assert arrival(n,S)==Df
 counts=defaultdict(int)
 for es in S.values():
  for e in es:counts[e]+=1
 assert max(counts.values())<=K
N=0
for v in (1,2,3):
 for truth in product(range(2),repeat=v):
  tt={2*x+truth[x] for x in range(v)}
  cs=[list(c) for j in range(1,v+1) for c in combinations(range(2*v),j) if len({l//2 for l in c})==j and tt.intersection(c)]
  for i in range(len(cs)):
   for K in (1,2,3,5):
    test(v,cs[i:i+3],truth,K,i%3);N+=1
print("Exact constructed YES matrix and forcing checks",N)
