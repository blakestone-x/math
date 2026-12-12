"""Six centers, full occupation, four singles. Python 3, assertions on."""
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
   if all(not n or n&C for n in N):yield G,N

def subsets(xs):
 for n in range(len(xs)+1):
  yield from combinations(sorted(xs),n)


def near_mark(e,G):
 for f in G:
  if set(e)&set(f):continue
  a,b,c,d=sorted(e+f)
  if e not in ((a,c),(b,d)) and not {(a,c),(b,d)}<=set(G):return False
 return True

def check(G,N):
 A={i for i in H if N[i]}
 ct["graphs"]+=1
 B={i for i in A if len(N[i]&C)==2}
 M0=[(i,j) for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1]
 assert not any(N[i]&N[j] for i,j in G)
 assert all(len(N[i]&N[j])<=1 for i,j in edges)
 assert all(tuple(sorted(N[i]&C)) in adj for i in B)
 for i in B:
  if N[i]<=B:assert len(N[i])==2

 assert not set(G)&adj
 assert any(len(set(sum(Q,())))==4 and sum(i in set(sum(Q,())) and j in set(sum(Q,())) for i,j in G)==2 for Q in combinations(G,2))
 assert len(M0)<=5
 if B:
  assert any(not near_mark(tuple(sorted(N[i]&C)),G) for i in B)
 else:
  assert all(len(N[i]&C)==1 for i in A)
  ct["matching"]+=1
 if not M0:return
 z=9-len(A)
 U=B
 def near(i,j):
  for u,v in G:
   if len({u,v,i,j})!=4:continue
   a,b,c,d=sorted((u,v,i,j))
   if ((u,v) not in ((a,c),(b,d))) and (a,c) not in G and (b,d) not in G:return False
  return True
 allowed0={i:{c for c in C if c!=i and all(c in N[i] or c in N[v] for v in N[i]) and (c in N[i] or near(i,c))} for i in A}
 share={(i,k) for i in A for k in A if k not in N[i] and not N[i]&N[k]}
 for MM in subsets(M0):
  if not MM:continue
  M=set(MM)
  low={i for i in U if tuple(sorted(N[i]&C)) in M}
  allowed={i:{c for c in allowed0[i] if pair(i,c) not in M} for i in A if not low or i not in U or i in low}
  if sum(not allowed.get(i) for i in A)>len(M)-1:continue
  order=sorted(A,key=lambda i:len(allowed.get(i,set())))
  offs={i:sorted(allowed.get(i,set())) for i in A}
  cap=len(M)-1
  Js=[set(e) for e in sorted(adj)]
  opts={i:([k for k,ss in enumerate(Js) if ss<=allowed.get(i,set())] if i not in U else [Js.index(N[i]&C)] if i in allowed else []) for i in A}
  def go(a,r,ou,sn):
   if r>cap or len(sn)>4:return
   if a==len(A):
    mc=cap-r
    ct['assigned',z]+=1
    losses={i for i in (C&B)-set(sn) if N[i]<=B&ou.keys()}
    if z<=2 and len(losses)>mc+4-len(sn):return
    ct['last',z]+=1
    assert len(B)==2 and B<=C
    assert all((i in B)==(len(N[i])>=2) for i in H)
    assert all(len(set(e)&B)==1 for e in G)
    stars.add((tuple(sorted(V)),G))
    return
   i=order[a]
   for j in opts[i]:
    if not any(j==p and (i,k) not in share for k,p in ou.items()):go(a+1,r,ou|{i:j},sn)
   if i not in U:
    for s in offs[i]:
     for j,v in enumerate(sn):
      if s==v and not any(j+6==p and (i,k) not in share for k,p in ou.items()):go(a+1,r,ou|{i:j+6},sn)
     go(a+1,r,ou|{i:len(sn)+6},sn+[s])
   go(a+1,r+1,ou,sn)
  go(0,0,{},[])
from fractions import Fraction as F
m=F(63,200)
assert F(1415,1000)**2>2 and (F(1415,1000)+m)**2<3
assert (1-F(43,50)*m)**2+(1-F(43,50)*m)*m+m*m<1
assert 1-9*m*m/4>F(88,100)**2>27*m*m/4
assert F(88,100)*F(2,3)>m
assert F(1013,1000)**2*(1-m*m/4)>1
assert F(86,100)/(2*(1+m))>F(1013,4000)
ct=Counter();stars=set()
for G,N in allgs():check(G,N)
print("graphs",ct["graphs"],"without pivots",ct["matching"])
for z in range(4):print("inactive",z,"assignments",ct['assigned',z],"retained",ct['last',z])
print("distinct retained star labels",len(stars))
