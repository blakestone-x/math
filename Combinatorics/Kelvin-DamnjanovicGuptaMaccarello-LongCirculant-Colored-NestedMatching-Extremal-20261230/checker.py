from itertools import combinations, product
def cases(n,s):
 edges=[(i,j) for i in range(n) for j in range(i+1,n) if min(j-i,n-j+i)>=s]
 ix={e:i for i,e in enumerate(edges)}
 N=1<<len(edges)
 masks=[[] for _ in range(n//2+1)]
 for p in range(1,n//2+1):
  for sub in combinations(range(n),2*p):
   for k in range(2*p):
    w=sub[k:]+sub[:k]
    es=[tuple(sorted((w[i],w[-1-i]))) for i in range(p)]
    if all(e in ix for e in es): masks[p].append(sum(1<<ix[e] for e in es))
 nu=[0]*N
 for p in range(1,len(masks)):
  for q in set(masks[p]):nu[q]=p
 for q in range(1,N):
  for a in range(len(edges)):
   if q>>a&1:nu[q]=max(nu[q],nu[q^(1<<a)])
 size=[i.bit_count() for i in range(N)]
 count=0
 caps=range(n//2+1)
 for k in range(1,4 if n<=5 else 3):
  for bs in product(caps,repeat=k):
   if tuple(sorted(bs))!=bs:continue
   # exact DP by splitting disjoint subset(s); final color can omit edges
   dp=[0]*N
   for idx,b in enumerate(bs):
    if b==0:continue
    if dp[-1]==0:
     dp=[size[q] if nu[q]<=b else 0 for q in range(N)]
     for a in range(len(edges)):
      for q in range(N):
       if q>>a&1:dp[q]=max(dp[q],dp[q^(1<<a)])
    else:
     nd=[0]*N
     for q in ([N-1] if idx==len(bs)-1 else range(N)):
      u=q
      while True:
       if nu[u]<=b:nd[q]=max(nd[q],size[u]+dp[q^u])
       if u==0:break
       u=(u-1)&q
     dp=nd
   t=sum(b%2 for b in bs); B=sum(bs)
   exp=len(edges) if t>=n else min(len(edges),n*B-t*(t-1)//2)
   assert dp[-1]==exp,(n,s,bs,dp[-1],exp)
   count+=1
 return count,N
c=0; states=0
for n in range(2,7):
 for s in range(1,n//2+1):
  a,b=cases(n,s);c+=a;states+=b
  print(n,s,a,b,flush=True)
print('PASS',c,'capacity multisets',states,'host subsets')
