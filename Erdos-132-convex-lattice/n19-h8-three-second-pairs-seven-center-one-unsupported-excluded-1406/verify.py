"""Fully occupied seven-center row with one unsupported site. Python 3."""
from itertools import combinations
from collections import Counter
H=range(8)
edges=list(combinations(H,2))
def pair(i,j):return min(i,j),max(i,j)
def graphs(G,tail):
 N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
 if all(N):
  if all(x not in C for i in H for x in sorted(N[i],key=lambda v:(v-i)%8)[1:-1]):
   yield G,N
 for k,(i,j) in enumerate(tail):
  if len((N[i]|{j})&C)>2 or len((N[j]|{i})&C)>2: continue
  after=[(u,v) for u,v in tail[k+1:] if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
  yield from graphs(G+((i,j),),after)
C=set(range(1,8));J0={pair(i,i+1) for i in range(1,7)}|{(1,7)}


def diagonal(e,f,G,need):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 diag={(a,c),(b,d)}
 return e in diag or len(diag&G)>=need
def triples(G):
 for E in combinations([e for e in edges if e not in G],3):
  if not all(diagonal(e,f,G,2) for e in E for f in G):continue
  if not all(diagonal(e,f,G,1) for e,f in combinations(E,2)):continue
  yield set(E)



def run():
 global G,N
 for G0,N in graphs((),edges):
   G=set(G0)
   if not all(x&C for x in N):continue
   counts["pre"]+=1
   assert any(len(set(e+f+g))==6 for e,f,g in combinations(G,3))
   if any(len(N[v]&C)<2 for v in N[0]):continue
   assert len(N[0])==1 and not G&J0
   assert all(not N[x]&N[y] for x,y in G)
   assert all(len(N[x]&N[y])<=1 for x,y in edges)
   assert any(len(set(t))==6 and sum(set(h)<=set(t) for h in G)<=4
              for e,f,g in combinations(G,3) for t in [e+f+g])
   p=next(iter(N[0]))
   assert 0 in sorted(N[p],key=lambda i:(i-p)%8)[1:-1]
   C0=set(C);b=[]
   while C0:
    s={C0.pop()}
    while True:
     new=set.union(*(N[v] for v in s))&C0
     if not new:break
     C0-=new;s|=new
    b.append(len(s))
   k=''.join(map(str,sorted(b)))+('c' if len(G)==8 else '')
   yield k

from itertools import combinations_with_replacement as rep
def check(M,S):
 budget=len(M)+1
 leaves=[i for i in H if i not in piv]
 avail={i:{c for c in C if c==next(iter(N[i])) or c in N[next(iter(N[i]))]-{i} and i in C and pair(i,c) not in M} for i in leaves}
 for k in range(len(M)+1):
  for exc in combinations(piv,k):
   mixed=piv-set(exc)
   if B&M and any(tuple(sorted(N[i]&C)) not in M for i in mixed):continue
   bad={c for c in C-set(S) if N[c]-piv or (c in piv and N[c]<=mixed)}
   # Loss 1 for a leaf partner, Loss 2 for all partners mixed pivots.
   if len(bad)+k>budget:continue
   def rec(j,out,r):
    if j<len(leaves):
     i=leaves[j]
     for q,t in enumerate(S+(10,)):
      if t not in avail[i] and t!=10:continue
      if any(v==q and (w in N[i] or N[w]&N[i]) for w,v in out.items()):continue
      yield from rec(j+1,out|{i:q},r)
     if r<len(M):yield from rec(j+1,out,r+1)
     return
    loss=set(bad)
    for i,q in out.items():
     if q<3 and S[q] not in N[i]:loss.add(S[q])
    for i,j in M:
     v=next(iter(N[i]))
     if i in out and j in out and out[i]!=3 and out[j]!=3 and S[out[i]]==S[out[j]]==v and any(tuple(sorted(N[c]&C)) not in M for c in mixed):loss.add(v)
    rhs=budget-int(3 in out.values())
    if r+max(1,len(loss))<=rhs:
     yield M,S,exc,loss,{i:(S+(10,))[q] for i,q in out.items()}
   yield from rec(0,{},k)
def rows():
 for k in range(len(M0)+1):
  for M in combinations(M0,k):
   for S in rep(sorted(C),3):yield from check(set(M),S)

counts=Counter()
for kind in run():
 counts[kind]+=1
 M0={e for e in edges if N[e[0]]==N[e[1]] and len(N[e[0]])==1 and e[1]-e[0] in (1,7)}
 B={tuple(sorted(x&C)) for x in N if len(x&C)==2}
 piv={i for i in C if len(N[i]&C)==2}
 assert B<=J0 and len(M0)<=2
 assert all(len(N[i])==1 for i in set(H)-piv)
 assert all(B-E for E in triples(G))
 for M,S,exc,loss,out in rows():
    assert kind=='34' and len(piv)==3 and len(G)==6
    p=next(i for i in piv if not N[i]&piv)
    assert len(N[p]&C)==2 and all(len(N[j])==1 for j in N[p])
    if len(M)==1:
        assert not exc and (10 in out.values() or len(out)<5)
        counts['one']+=1
        continue
    assert len(M)==2 and M=={(0,1),(0,7)} and N[p]=={0,1,7}
    if not exc or exc==(p,):
        counts['short']+=1
        continue
    assert len(exc)==1 and 10 in [out.get(i) for i in N[p]]
    assert 10 in [out.get(i) for i in set(H)-N[p]-{p}]
    counts['shared']+=1
assert counts=={'pre':50,'223':1,'25':3,'34':6,'7':5,'7c':1,
                'one':296,'short':670,'shared':32}
print(sorted(counts.items()))
from fractions import Fraction as F
from math import comb
def asin(x):
    assert 0<x<=F(1,2)
    s=sum(F(comb(2*j,j),4**j*(2*j+1))*x**(2*j+1) for j in range(15))
    return s,s+x**31/(1-x*x)
def coslo(t):
    return 1-t*t/2+t**4/24-t**6/720
d=F('1.15');m=F('.17')
assert coslo(F('.361'))>(d+1)/(2*d) and coslo(F('.516'))>1/d
assert 3*F('.361')+4*F('.516')>F('3.14160')
assert (d*d-1-m*m)**2<3*m*m
assert asin(1/(2*d))[0]>F('.4497')
assert 2*F('3.14159')-F('3.14160')**2/(6*F('.4497'))>F('2.62')
assert 18*asin(m/2)[1]+F('3.14160')/3<F('2.59')
print('angular and perimeter comparisons PASS')
