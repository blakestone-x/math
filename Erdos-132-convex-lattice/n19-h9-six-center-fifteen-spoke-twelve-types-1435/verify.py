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

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&set(G))>=need

ct=Counter();graph_count=gap_count=0
def gps(G,N):
 S=[N[i]&C for i in H]
 if any(len(s)==2 and tuple(sorted(s)) not in adj for s in S):return
 for a,b in zip(L,L[1:]+L[:1]):
  W={i for i in V if (i-a)%9<(b-a)%9}
  if any(any(len(S[i])<2 for i in N[t]) for t in V-W):continue
  yield W,pair(a,b)
def subsets(xs):
 for n in range(len(xs)+1):
  yield from combinations(sorted(xs),n)

def strict(G,N,gap):
 A={i for i in H if N[i]}
 S=[N[i]&C for i in H]
 B={i for i in A if len(S[i])==2}
 U={i for i in B if tuple(sorted(S[i]))!=gap}
 M0=[(i,j) for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1]
 z=9-len(A)
 if not M0 and z<3:return False
 def near(i,j):
  for u,v in G:
   if len({u,v,i,j})!=4:continue
   a,b,c,d=sorted((u,v,i,j))
   if ((u,v) not in ((a,c),(b,d))) and (a,c) not in G and (b,d) not in G:return False
  return True
 allowed0={i:{c for c in C if c!=i and all(c in N[i] or c in N[v] for v in N[i]) and (c in N[i] or near(i,c))} for i in A}
 for MM in subsets(M0):
  M=set(MM)
  cap=len(M)-1+int(z==3)
  if cap<0:continue
  low={i for i in U if tuple(sorted(N[i]&C)) in M}
  misses=0;failed=[]
  for i in A:
   if i in U:
    misses+=bool(low and i not in low)
   else:
    if not any(pair(i,c) not in M for c in allowed0[i]):failed.append(i)
  def can(k,left,r):
   if r>cap:return False
   if k==len(failed):return True
   return can(k+1,left,r+1) or any(can(k+1,left-{t},r) for t in left if (failed[k]-t)%9 in (1,8))
  if can(0,set(H)-A,misses):return True
 return False
for G,N in allgs():
 graph_count+=1
 assert any(len(set(sum(s,())))==6 for s in combinations(G,3)) or any(
    len(set(e+f))==4 and sum(set(t)<=set(e+f) for t in G)==2 for e,f in combinations(G,2))
 p=list(gps(G,N))
 if not p:continue
 assert not any(N[i]&N[j] for i,j in G)
 assert all(len(N[i]&N[j])<2 for i,j in edges)
 for W,gap in p:
  gap_count+=1
  for n in N:
   if len(n&C)!=2:continue
   e=tuple(sorted(n&C))
   assert any(not diagonal(e,f,G,2)for f in G),(V,G,e)
  if any(len(n & C)==2 and tuple(sorted(n&C))!=gap for n in N) and not strict(G,N,gap):continue
  g0=tuple(sorted(pair(L.index(i),L.index(j)) for i,j in G if {i,j}<=C))
  g=min((tuple(sorted(pair((u*s+x)%6,(v*s+x)%6)for u,v in g0)),tuple(sorted((L.index(u)*s+x)%6 for u in gap))) for x in range(6) for s in [-1,1])
  ct[g]+=1
print("graphs",graph_count,"gaps",gap_count,"retained before P6",sum(ct.values()))
for (g,e),n in sorted(ct.items()):
 print(" ".join(f"{x}{y}" for x,y in g),"gap",f"{e[0]}{e[1]}",n)
print("without P6",sum(n for (g,e),n in ct.items()if len(g)<5))

