"""One missing junction at six centers. Python 3, assertions on."""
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
stats=Counter();kept=Counter()
for G,N in allgs():
 c=sorted(len(N[i]&C) for i in C)
 if c!=[1,1,1,1,2,2]:continue
 S=[n&C for n in N]
 B={i for i in H if len(S[i])==2}
 if any({i,j}<=B&C for i,j in G):continue
 A={i for i in H if N[i]}
 z=9-len(A)
 if any(not S[i] for i in A):continue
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
  stats["bare"]+=1
  M0=[(i,j)for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1]
  hubs={i for i in C if len(S[i])==2}
  def paths(P):
   ns=sorted(N[P],key=lambda j:(j-P)%9)
   assert {ns[0],ns[-1]}==S[P]
   return [pair(i,j) for i,j in zip(ns,ns[1:])]
  loc=set();Z=set(H)-A

  def alloc(T,left,AA,uses):
   if T:
    t=min(T)
    yield from alloc(T-{t},left,AA,uses)
    for i in left-U:
     if (i-t)%9 in (1,8) and S[i]&set(gap):yield from alloc(T-{t},left-{i},AA|{i},uses+[(i,t)])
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
     if len(R-AA-X)>5:continue
     hits={i for i in R-AA}
     linked=[e for e in M if set(e)<=hits]
     if X-low and len(linked)>cap:continue
     active=X&hubs
     full=[i for i in hubs if set(paths(i))<=set(M)]
     n=len(active)
     d=n+len(full)
     if len(linked)>cap and n==0:d+=1
     if d<2:
      assert z==1 and cap==0 and AA<=B and AA
      stats["forced"]+=1
      continue
     if n==2:
      mode='S'
      i=min(hubs)
     elif n==1:
      i=next(iter(active))
      if i in full:mode='K'+str(len(paths(i)))
      else:
       i=next(iter(hubs-{i}));mode='O'+str(len(paths(i)))
     elif len(linked)>cap:
      i=min(full,key=lambda t:len(paths(t)));q=len(paths(i))
      mode='L'+str(q) if q!=1 else 'K1'
     else:
      i=min(full,key=lambda t:len(paths(t)));j=next(iter(hubs-{i}));mode='F'+str(len(paths(i)))+str(len(paths(j)))
     j=next(iter(hubs-{i}))
     l=sorted(C,key=lambda k:(k-i)%9)
     if l[1]!=j:l=[l[0]]+l[:0:-1]
     assert l[1]==j and S[i]==set(l[2:4]) and S[j]==set(l[4:6])
     m=next(k for k in range(6) if pair(l[k],l[(k+1)%6])==gap)
     if mode=='S' and m==5:m=1
     loc.add((mode,m))
  for key in loc:kept[key]+=1
  stats["labels to chart"]+=bool(loc)
masks={s:sum(1<<g for m,g in kept if s==m)for s in sorted(set(k for k,g in kept))}
assert masks==dict(S=11,K1=63,K2=59,K3=59,K4=59,L2=63,L3=55,O1=4,O2=47,O3=37,O4=47,F14=20,F22=20,F23=20)
print(sorted(stats.items()))
print("chart labels",sum(kept.values()),"gap cases",len(kept))
print("masks",sorted(masks.items()))
