"""Induced P4 plus P2 at six centers, one missing junction. Python 3, assertions on."""
from itertools import combinations
from collections import Counter
H=range(9)
edges=list(combinations(H,2))
def pair(i,j):return min(i,j),max(i,j)
def graphs(G,tail):
 N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
 if all(N[i] for i in C):
  if all(x not in C for i in H for x in sorted(N[i],key=lambda v:(v-i)%9)[1:-1]):
   yield G,N
 for k,(i,j) in enumerate(tail):
  if len((N[i]|{j})&C)>2 or len((N[j]|{i})&C)>2: continue
  after=[(u,v) for u,v in tail[k+1:] if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
  yield from graphs(G+((i,j),),after)
def allgs():
 global C,V,L,adj
 for u,v in combinations(range(1,9),2):
  if not (u<=v-u<=9-v):continue
  V={0,u,v};C=set(H)-V
  L=sorted(C)
  adj={pair(i,j) for i,j in zip(L,L[1:]+L[:1])}
  for G,N in graphs((),edges):
   yield G,N

def subsets(xs):
 for n in range(len(xs)+1):
  yield from combinations(sorted(xs),n)
stats=Counter()
for G,N in allgs():
 c=sorted(len(N[i]&C) for i in C)
 if c!=[1,1,1,1,2,2]:continue
 S=[n&C for n in N]
 B={i for i in H if len(S[i])==2}
 if not any({i,j}<=B&C for i,j in G):continue
 A={i for i in H if N[i]}
 z=9-len(A)
 assert all(any(i<c<j for c in C) and any(c<i or c>j for c in C) for i,j in G)
 assert all(len(N[i]&N[j])<2 for i,j in edges)
 assert all(not (N[i]&N[j]) for i,j in G)
 for i in B:
  e=tuple(sorted(S[i]))
  assert e in adj
  def blocks(t):
   if set(e)&set(t):return False
   a,b,c,d=sorted(e+t)
   return t not in ((a,c),(b,d)) and ((a,c) not in G or (b,d) not in G)
  assert any(blocks(t)for t in G)

 for gap in adj:
  U={i for i in B if tuple(sorted(S[i]))!=gap}
  assert U&C
  F={i for i in A if not S[i]}

  M0=[(i,j)for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1 ]
  stats["bare"]+=1
  if z==3:assert not M0
  if not M0:continue
  Z=set(H)-A
  def alloc(T,left,AA,uses):
   if T:
    t=min(T)
    yield from alloc(T-{t},left,AA,uses)
    for i in left-U:
     if (i-t)%9 in (1,8) :yield from alloc(T-{t},left-{i},AA|{i},uses+[(i,t)])
   else:yield AA,uses

  for M in subsets(M0):
   if not M:continue
   low={i for i in U if tuple(sorted(S[i]))in M}
   for Miss in subsets(A):
    if len(Miss)>=len(M):continue
    X=U-set(Miss);R=A-set(Miss)
    if low and X-low:continue
    cap=len(M)-1-len(Miss)
    for AA,uses in alloc(Z,R,set(),[]):
     if len(R-AA-X)>5 or (R-AA)&F:continue

     hits={i for i in R-AA}
     linked=[e for e in M if set(e)<=hits]
     if X-low and len(linked)>cap:continue
     nn=[e for e in M if set(e)<=R and S[e[0]]]
     if X&C and B&C<=R and len(nn)>cap:continue

     assert X&C and B&C<=R and cap==0
     assert len(set(Miss)&C)+z<=1
     for a in C&set(Miss):
      assert any(a in e and set(e)-{a}<=R for e in M)
     stats["z"+str(z)+" missedC"+str(len(set(Miss)&C))]+=1
     stats["residual"]+=1
assert (stats["bare"],stats["residual"])==(4638,465)
print(sorted(stats.items()))
from math import isqrt
k=10**10
def up(x):return isqrt(x)+1
def bins():
 count=0
 for i in range(10100,12000):
  lo=i*k//10000
  hi=(i+1)*k//10000
  p=lo*lo-k*k
  r=lo*(lo-k)
  h=up(2*k*k)*(k-isqrt(p))//k+1
  if h*h<r:continue
  x=min(k,h+up(h*h-r))
  wm=up(4*hi*hi-x*x)-isqrt(4*k*k-x*x)
  lower=2*isqrt(r)+4*isqrt(p)
  assert 100*lower>883*wm
  count+=1
 print("scalar bins",1900,"of which",count,"pass h bound")
bins()
