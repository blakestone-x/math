"""Seven-center strict-cone assignment ledger. Python 3, assertions on."""
from itertools import combinations,combinations_with_replacement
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
def hinges(N):return {(i,j) for i,j in edges if j-i in (1,7) and N[i]==N[j] and len(N[i])==1}
from fractions import Fraction as F
from math import comb

def asin_bounds(x):
    assert 0<=x<=F(2,3)
    s=sum(F(comb(2*j,j),4**j*(2*j+1))*x**(2*j+1) for j in range(20))
    return s,s+x**41/(1-x*x)
def lo(x):return asin_bounds(x)[0]
def hi(x):return asin_bounds(x)[1]
def arctan(x):
    s=sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(12))
    return s,s+x**25/25
def arith():
    a,b=arctan(F(1,5));c,d=arctan(F(1,239))
    L,U=F('3.14159'),F('3.14160')
    assert L<16*a-4*d<16*b-4*c<U
    D=F('1.19656');m=F('.22107');r=F('.208')
    assert 4*(2-D*D)**2 < D*D*(D-1)*(3*D+1)
    assert (D*D-1-m*m)**2 < 3*m*m
    def upper(t):return 20*hi(t/2)+2*hi((1+t)/2)-L/3
    assert upper(m)<F('2.482')
    assert upper(r)<F('2.34')<2*L-U**2*D/3
    x,y=r/(2*D),1/(2*D)
    assert 5*hi(x)+2*hi(y)<L/2 and 4*lo(x)+3*lo(y)>U/2
    # use a simple upper bound for the remaining angular variable
    z=F('.3606')
    assert U/2-4*lo(x)-2*lo(y)<z
    assert 4*L/3-8*hi(r/2)-2*hi(D*(z-z**3/6+z**5/120))>F('2.482')
    print('perimeter comparisons PASS')
arith()
C=set(range(1,8));J0={pair(i,i+1) for i in range(1,7)}|{(1,7)}
def check(G,N,M,J,S):
 sites=[set(e) for e in sorted(J)]+[{c} for c in S]
 opts={}
 for i in H:
  allow={c for c in C if c!=i and pair(c,i) not in M and all(c in N[i] or c in N[v] for v in N[i])}
  allow={c for c in allow if not any(pair(i,x) in M and pair(c,x) in M for x in H)}
  opts[i]=[k for k,r in enumerate(sites) if r<=allow]
  if not opts[i]:return 
 order=sorted(H,key=lambda i:len(opts[i]))
 if any(len(N[i]&C)==2 and tuple(sorted(N[i]&C)) in J&M for i in H):
  if any(len(N[i]&C)==2 and tuple(sorted(N[i]&C)) not in M for i in H):return
 def rec(k,out):
  if k==8:
   # arcs with forced losses
   bad=set()
   for i,j in M:
    v=next(iter(N[i]))
    if sites[out[i]]==sites[out[j]]=={v} and S.count(v)==2 and any(len(N[q]&C)==2 and tuple(sorted(N[q]&C)) not in M for q in H):bad.add(v)
   for i,y in out.items():
    if len(sites[y])!=1: continue
    c=next(iter(sites[y]))
    if pair(c,i) in J and S.count(c)<4:bad.add(c)
    if any(pair(i,j) in M and pair(c,j) in J for j in H) and S.count(c)<3:bad.add(c)
   for c in C-set(S):
    adj={v for e in J if c in e for v in e if c!=v}
    if len(adj)==2 and not adj&N[c] and any(N[w]&C=={c} for w in N[c]):bad.add(c)
   if len(bad)>1: counts["arc"]+=1;return
   if any(len(N[q]&C)==2 and tuple(sorted(N[q]&C)) in J and any(all(pair(v,r) in M for v in N[q]&C) for r in H) for q in H) and any(len(N[a]&C)==len(N[b]&C)==2 for a,b in G if a in C and b in C): counts["path"]+=1;return
   yield out;return
  i=order[k]
  for o in opts[i]:
   if any(s==o and (j in N[i] or N[i]&N[j]) for j,s in out.items()):continue
   yield from rec(k+1,out|{i:o})
 yield from rec(0,{})
counts=Counter()
def packed(G):
 for K in combinations(G,3):
  vv=set(sum(K,()))
  if len(vv)==6 and sum({a,b}<=vv for a,b in G)<=4:return True
 return False

for G,N in graphs((),edges):
 if len(G)==4:continue
 counts['graphs']+=1
 assert not J0.intersection(G)
 assert not any(N[i]&N[j] for i,j in G)
 assert all(len(N[i]&N[j])<2 for i,j in edges)
 M=hinges(N)
 assert len(M)<=2
 counts['hinges'+str(len(M))]+=1
 if M: assert packed(G)
 if len(M)!=2:continue
 for gap in sorted(J0):
  J=J0-{gap}
  for S in combinations_with_replacement(sorted(C),5):
   counts['ledgers']+=1
   assert not next(check(G,N,M,J,S),None)
print(sorted(counts.items()))
print('strict survivors 0')

