"""Seven-center strict-cone assignment ledger. Python 3, assertions on."""
from itertools import combinations,combinations_with_replacement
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
 assert F(49,50)**2+F(17,100)**2<1
 assert 1+F(43,50)*u-4*u*u>2*u
 assert 4*u<1+F(43,50)*u
 assert F(53,50)**2*(1-u*(1+u)/4)>1
 assert F(1013,1000)**2*(1-u*u/4)>1
 c=F(53,50);k=F(1013,1000);a=F(27,100)
 assert (1-c*a)**2>k*k*F(4,3)*a*(1+a)
 for x in (a,u):assert x*(1-c*x)**2>k*k*u*u*(1+x)
 print('strict angular inequalities PASS')

def subsets(xs):
 for n in range(len(xs)+1):
  yield from combinations(sorted(xs),n)

def check(G,N,ct):
 A={i for i in H if N[i]}
 z=9-len(A)
 B={i for i in A if len(N[i]&C)==2}
 assert not any(N[i]&N[j] for i,j in G)
 assert all(len(N[i]&N[j])<2 for i,j in edges)
 assert all(tuple(sorted(N[i]&C)) in adj for i in B)
 assert any(len({i for e in P for i in e})==6 for P in combinations(G,3))
 M0=[(i,j) for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1]
 assert len(M0)<=3 and (z!=2 or len(M0)<=1)
 ct['graphs',z]+=1
 for MM in subsets(M0):
  if not MM:continue
  M=set(MM)
  low={i for i in B if tuple(sorted(N[i]&C)) in M}
  allowed={i:{c for c in C if c!=i and pair(i,c) not in M and all(c in N[i] or c in N[v] for v in N[i])} for i in A if not low or i not in B or i in low}
  for S in combinations_with_replacement(sorted(C),3):
   sites=[set(e) for e in sorted(adj)]+[{c} for c in S]
   for lost in range(len(M)):
    ct['ledgers',z]+=1
    cap=len(M)-1-lost+(z if lost else 0)
    opts={i:[] for i in A}
    for i in A:
     for j,ss in enumerate(sites):
      if not ss<=allowed.get(i,set()):continue
      if not lost and not z and j>=7:
       c=S[j-7]
       if pair(c,i) in adj and S.count(c)<3:continue
       if any(pair(c,u) in adj and pair(i,u) in M for u in C) and S.count(c)<2:continue
      opts[i].append(j)
    if sum(not x for x in opts.values())>cap:continue
    order=sorted(A,key=lambda i:len(opts[i]))
    reg={i for i in C-set(S) if all(pair(i,j) not in adj for j in N[i])}
    small={k for k in B if len(N[k])==3 and sum(set(e)<=N[k] for e in M)==2}
    def go(a,r,out):
     if r>cap:return
     if a==len(A):
      ct['assignments',z]+=1
      bad={i for i in reg if not N[i]<=B or i in B and N[i]<=B&out.keys()}
      if len(bad)>lost+z:
       ct['arc',z]+=1
       return
      for i,j in combinations(out,2):
       if out[i]==out[j] and len(N[i])==len(N[j])==1:
        v,=N[i];w,=N[j]
        if {i,j,v,w}<=C and len(N[v])==len(N[w])==2 and w in N[v] and {v,w}<=B&out.keys() and small&out.keys():
         ct['path',z]+=1
         return
      raise AssertionError((V,G,M,S,lost,out))
     i=order[a]
     for j in opts[i]:
      if any(j==p and (N[i]&N[k] or k in N[i]) for k,p in out.items()):continue
      go(a+1,r,out|{i:j})
     go(a+1,r+1,out)
    go(0,0,{})

arithmetic()
ct=Counter()
for G,N in allgs():check(G,N,ct)
for z in range(3):
 assert ct['assignments',z]==ct['arc',z]+ct['path',z]
 print('inactive',z,'graphs, ledgers, assignments, arc, path:',
       *(ct[k,z] for k in ('graphs','ledgers','assignments','arc','path')))
print('unresolved 0')
