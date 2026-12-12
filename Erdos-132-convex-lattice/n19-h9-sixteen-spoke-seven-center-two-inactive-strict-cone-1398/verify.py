"""Two inactive hull vertices, one gap, seven centers, strict cone. Python 3, assertions on."""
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
 for u in range(1,5):
  V={0,u};C=set(H)-V
  L=sorted(C)
  adj={pair(i,j) for i,j in zip(L,L[1:]+L[:1])}
  for G,N in graphs((),edges):
   yield G,N

from fractions import Fraction as F
def arithmetic():
 u=F(63,200);m=F(23,100)
 assert F(137,100)+u<F(17,10)
 assert 3*F(137,100)**2>(1+F(137,100))**2
 assert F(43,25)**2<3
 assert (1-F(43,50)*u)**2+(1-F(43,50)*u)*u+u*u<1
 assert (2*F(5,6)**2-1)**2<1-F(11,12)**2
 assert 1+F(43,25)*m+m*m>F(6,5)**2
 assert F(49,50)**2+F(17,100)**2<1
 assert F(98,100)*(F(94,100)-u)>F(1,2)
 assert F(101,100)**2*(1-(m/2)**2)>1
 assert 2*(1-F(14,100)*m)*(1-m)**2>1
 assert 4*F(99,100)**2 < 4-m*m
 assert F(101,200)*m<F(7,60)
 assert 1-F(14,100)*m-m>F(73,100)
 assert F(98,100)**2+F(14,100)**2<1
 assert F(98,100)*F(73,100)>F(14,100)
 assert F(1,100)/(1-F(1,100)*m)<F(1,90)
 assert F(1,90)<F(1,60)-F(1,60)**3/6
 assert 2*(1-F(1,100)*m)**2>(1+m)**2
 print("angular and projection inequalities PASS")

def subsets(xs):
 for n in range(len(xs)+1):
  yield from combinations(sorted(xs),n)


def check(G,N):
 ct["graphs"]+=1
 A={i for i in H if N[i]}
 z=9-len(A)
 B={i for i in A if len(N[i]&C)==2}
 M0=[(i,j) for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1]
 assert not any(N[i]&N[j] for i,j in G)
 assert all(len(N[i]&N[j])<=1 for i,j in edges)
 assert all(tuple(sorted(N[i]&C)) in adj for i in B)
 for i in B:
  if N[i]<=B:assert len(N[i])==2
 assert any(len(set(sum(Q,())))==6 for Q in combinations(G,3))
 assert not set(G)&adj
 assert len(M0)<=1
 if not M0:return
 def near(i,j):
  for u,v in G:
   if len({u,v,i,j})!=4:continue
   a,b,c,d=sorted((u,v,i,j))
   if ((u,v) not in ((a,c),(b,d))) and (a,c) not in G and (b,d) not in G:return False
  return True
 allowed0={i:{c for c in C if c!=i and all(c in N[i] or c in N[v] for v in N[i]) and (c in N[i] or near(i,c))} for i in A}
 share={(i,k) for i in A for k in A if k not in N[i] and not N[i]&N[k]}
 for gap in sorted(adj):
  U={i for i in B if tuple(sorted(N[i]&C))!=gap}
  ct['gaps']+=1
  for MM in subsets(M0):
   if not MM:continue
   M=set(MM)
   low={i for i in U if tuple(sorted(N[i]&C)) in M}
   allowed={i:{c for c in allowed0[i] if pair(i,c) not in M} for i in A if not low or i not in U or i in low}
   if sum(not allowed.get(i) for i in A)>len(M)-1+z:continue
   order=sorted(A,key=lambda i:len(allowed.get(i,set())))
   offs={i:sorted(allowed.get(i,set())) for i in A}
   cap=len(M)-1
   Js=[set(e) for e in sorted(adj-{gap})]
   opts={i:([k for k,ss in enumerate(Js) if ss<=allowed.get(i,set())] if i not in U else [Js.index(N[i]&C)] if i in allowed else []) for i in A}
   def go(a,r,ou,sn):
    if r>cap+z or len(sn)>4:return
    if a==len(A):
     mA=A-ou.keys()
     high={i for i in mA if i not in U and (not N[i]&C or N[i]&C&set(gap))}
     if not any(all(abs(i-v) in (1,8) for i,v in zip(sorted(mA),vs)) for vs in [list(V),list(V)[::-1]]):return
     if len(mA)-min(len(high),z)>cap:return
     assert len(sn)==4 and len(mA)==r and r in (1,2)
     assert any(len(K:=set(sum(Q,())))==6 and sum(i in K and j in K for i,j in G)<=4 for Q in combinations(G,3))
     if r==1:
      i,=mA
      assert MM==(gap,) and N[i]==set(gap) and U and not low
      assert all(ou[j]>=6 and sn[ou[j]-6]==i for j in gap)
     else:
      assert low and all(len(N[i])==1 for i in mA)
      assert set.union(*(N[i] for i in mA))<=set(gap)
      if len(set.union(*(N[i] for i in mA)))==1:ct["same"]+=1
     ct[r]+=1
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
arithmetic()
ct=Counter()
for G,N in allgs():
 if sum(not r for r in N)==2:check(G,N)
for k in ("graphs","gaps",1,2,"same"):print(k,ct[k])
print("unresolved 0")
