"""One unoccupied junction, seven centers, strict cone, nine active. Python 3, assertions on."""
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
 u=F(63,200)
 assert F(137,100)+u<F(17,10)
 assert 3*F(137,100)**2>(1+F(137,100))**2
 assert F(43,25)**2<3
 assert (1-F(43,50)*u)**2+(1-F(43,50)*u)*u+u*u<1
 assert (2*F(5,6)**2-1)**2<1-F(11,12)**2
 d=F(6,5);m=F(23,100)
 assert 1+F(43,25)*m+m*m>d*d
 x=F(793,1000)
 assert 3*m<x and (F(22,7)*d-3*(d-1))/4<x
 # lower bound for 2sqrt(1-s²)sqrt(1-t²)−d+2st at s=m/2, t=s/d.
 assert 1-F(99,100)**2>(m/2)**2
 assert 2-d-(m/12)**2*(1+(m/F(198,100))**2)>x
 assert F(53,50)**2*(1-u*(1+u)/4)>1
 assert F(1013,1000)**2*(1-u*u/4)>1
 c=F(53,50);k=F(1013,1000);a=F(27,100)
 assert (1-c*a)**2>k*k*F(4,3)*a*(1+a)
 for x in (a,u):assert x*(1-c*x)**2>k*k*u*u*(1+x)
 print('strict angular inequalities PASS')

def subsets(xs):
 for n in range(len(xs)+1):
  yield from combinations(sorted(xs),n)


def check(G,N):
 A={i for i in H if N[i]}
 ct['graphs']+=1
 B={i for i in A if len(N[i]&C)==2}
 M0=[(i,j) for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1]
 assert not any(N[i]&N[j] for i,j in G)
 assert all(len(N[i]&N[j])<=1 for i,j in edges)
 assert all(tuple(sorted(N[i]&C)) in adj for i in B)
 for i in B:
  if N[i]<=B:assert len(N[i])==2
 assert any(len(set(sum(Q,())))==6 for Q in combinations(G,3))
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
   if sum(not allowed.get(i) for i in A)>len(M)-1:continue
   order=sorted(A,key=lambda i:len(allowed.get(i,set())))
   offs={i:sorted(allowed.get(i,set())) for i in A}
   cap=len(M)-1
   Js=[set(e) for e in sorted(adj-{gap})]
   opts={i:([k for k,ss in enumerate(Js) if ss<=allowed.get(i,set())] if i not in U else [Js.index(N[i]&C)] if i in allowed else []) for i in A}
   def go(a,r,ou,sn):
    if r>cap or len(sn)>4:return
    if a==len(A):
     mc=cap-r
     ct['initial']+=1
     reg={i for i in C-set(sn)-set(gap) if all(pair(i,j) not in adj for j in N[i])}
     loss={i for i in reg if not N[i]<=B or i in B and N[i]<=U&ou.keys() and i in U}
     if len(loss)>mc+4-len(sn):return
     ct['arcs']+=1
     def own(i,p):return i in ou and p in (Js[ou[i]] if ou[i]<6 else [sn[ou[i]-6]])
     prod=[(i,j) for i,j in M if own(i,next(iter(N[i]))) and own(j,next(iter(N[i])))]
     if any(tuple(sorted(N[i]&C)) not in M for i in U&ou.keys()) and len(prod)>mc:return
     assert mc==0 and len(sn)==4
     assert any(len(K:=set(sum(Q,())))==6 and sum(i in K and j in K for i,j in G)<=4 for Q in combinations(G,3))
     X=U&ou.keys()
     cand=[p for p in C if sn.count(p)==2 and len([i for i,j in ou.items() if j>=6 and sn[j-6]==p and p in N[i]])==2]
     def split(p):
      ai=sorted(N[p],key=lambda v:(v-p)%9)
      ijs=[ai.index(i) for i,j in ou.items() if j>=6 and sn[j-6]==p]
      return max(ijs)-min(ijs)>=2 and (len(X)>=4 or p in X and sum(set(e)<=N[p] for e in M)==len(N[p])-1)
     assert any(split(p) for p in cand),(G,M,V,gap,ou,sn,X,cand)
     ct['final',len(M)]+=1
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
 if all(N):check(G,N)
print('graphs',ct['graphs'],'graph-gap pairs with candidate hull minimum',ct['gaps'])
print('assignments',ct['initial'],'after regular losses',ct['arcs'])
print('after linked minima',sum(ct['final',k] for k in range(1,10)))
print('split fan, two and three hull minima',ct['final',2],ct['final',3])
print('unresolved 0')
