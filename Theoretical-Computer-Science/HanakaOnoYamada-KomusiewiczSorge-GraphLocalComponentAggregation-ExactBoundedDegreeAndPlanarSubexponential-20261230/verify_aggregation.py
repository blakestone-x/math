from random import Random
from itertools import combinations
rng=Random(20150310749)
def parts(k,lo=1):
 if not k:yield ();return
 for t in range(lo,k+1):
  for P in parts(k-t,t):yield(t,)+P

def comps(G,S):
 S=set(S);L=[]
 while S:
  C={S.pop()};Q=list(C)
  while Q:
   u=Q.pop();N=G[u]&S;C|=N;S-=N;Q+=list(N)
  L.append(frozenset(C))
 return L

def solve(G,cost,w,A,k,maxi):
 L={t:[]for t in range(1,k+1)}
 for z in range(1,min(k,len(G))+1):
  for U in combinations(range(len(G)),z):
   C=frozenset(U);t=sum(cost[v]for v in C)
   if t<=k and len(comps(G,C))==1:L[t].append((C,frozenset(C|set().union(*(G[v]for v in C))),w[C]))
 for K in L.values():K.sort(key=lambda T:T[2],reverse=maxi)
 def best(M,B,P):
  if not M:return A(P)
  s=M[0];W=next((T for T in L[s]if not T[0]&B),None)
  if W is None:return None
  ans=None
  for t,T in [(s,W)]+[(t,T)for t in set(M)for T in L[t]if not T[0]&B and T[0]&W[1]]:
   M2=list(M);M2.remove(t);x=best(tuple(M2),B|T[1],P+[(t,T[2])])
   if x is not None and (ans is None or ((x>ans)if maxi else(x<ans))):ans=x
  return ans
 ans=None
 for M in parts(k):
  x=best(M,frozenset(),[])
  if x is not None and(ans is None or ((x>ans)if maxi else(x<ans))):ans=x
 return ans

def agg(P):
 # Cost-weighted monotone order statistic, not merely additive or associative.
 q=sorted(t*v for t,v in P)
 return (q[(len(q)-1)//2] + q[-1]) if q else 0
cnt=0
for n in range(1,9):
 for rep in range(18):
  G=[set()for _ in range(n)]
  for u,v in combinations(range(n),2):
   if rng.random()<.25:G[u].add(v);G[v].add(u)
  w={frozenset(C):rng.randrange(-20,21)for j in range(1,n+1)for C in combinations(range(n),j)if len(comps(G,C))==1}
  cost=[rng.randrange(1,4)for _ in range(n)]
  for k in range(1,min(sum(cost),6)+1):
   vals=[agg([(sum(cost[v]for v in C),w[C])for C in comps(G,S)])for j in range(1,n+1)for S in combinations(range(n),j)if sum(cost[v]for v in S)==k]
   for maxi in(True,False):
    want=(max(vals)if maxi else min(vals))if vals else None
    assert solve(G,cost,w,agg,k,maxi)==want
    cnt+=1
print(f'PASS {cnt} signed, nonadditive cost-dependent monotone median+maximum aggregate max/min comparisons on 144 graphs.')
