"""Seven active vertices, seven centers, one unsupported site. Python 3."""
from itertools import combinations,combinations_with_replacement
from collections import Counter
H=range(9)
edges=list(combinations(H,2))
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
  adj={tuple(sorted((i,j))) for i,j in zip(L,L[1:]+L[:1])}
  for G,N in graphs((),edges):
   yield G,N

from fractions import Fraction as F
def arithmetic():
 assert 2*F(11,12)**2-1<F(7,10) and F(7,10)**2<F(1,2)
 assert (2*F(5,6)**2-1)**2<1-F(11,12)**2
 m=F(23,100);d=F(6,5)
 assert F(43,25)**2<3
 assert 1+F(43,25)*m+m*m>d*d
 assert (1-F(43,50)*m)**2+m*m+(1-F(43,50)*m)*m<1
 assert F(43,50)*4>d*2
 r=1-F(7,50)*m
 assert r>F(24,25)
 assert F(7,50)/r<F(1,6)
 assert (1-m)**2+r*r>d*d and 3*(1-m)**2>d*d
 # Upper bound on derivative of asin through 1/(2r).
 assert F(5,4)**2*(1-1/(4*r*r))>1
 assert F(5,4)*F(7,50)/r<1
 assert m/(1-m)<F(1,2) and m/r<F(1,4)
 assert F(26,25)**2*(1-d*(d-1)/4)>1
 assert F(101,100)**2*(1-m*m/4)>1
 assert F(224,250)**2>F(7,4)**2*d*(d-1)
 assert F(302,100)**2<3*F(7,4)**2
 assert 4*m<F(43,50)*(1+F(43,50)*m)
 t=F(22,49)
 assert 1-t*t/2+t**4/24-t**6/720>F(9,10)
 d=F(5,4);m=F(13,50)
 a=d*t/2
 assert d*d-1<m*m+2*m*F(959,1000) and 1-a*a>F(959,1000)**2
 assert 3*(1-m)**2>d*d and m/(1-m)<F(1,2)
 assert F(101,100)**2*(1-m*m/4)>1
 assert F(101,100)**2*d*d<3
 assert 1/F(6,5)>4*F(1,5)
 assert F(104,100)**2*(1-F(23,100)**2)>1
 assert F(216,100)**2<3*4
 print('angular arithmetic PASS')

def subsets(S):
 for n in range(len(S)+1):
  yield from combinations(sorted(S),n)

def packing(G):
 if any(len({x for e in U for x in e})==8 for U in combinations(G,4)):return 'four'
 for U in combinations(G,3):
  W={x for e in U for x in e}
  if len(W)==6 and sum(i in W and j in W for i,j in G)<=4:return 'three'
 raise AssertionError(G)

arithmetic()
ct=Counter()
totals=Counter()
for G,N in allgs():
 A={i for i in H if N[i]}
 if len(A)!=7 or not all(N[i]&C for i in A):continue
 if len(G)==7:
  L0=sorted(C)
  assert set(G)=={tuple(sorted((L0[i],L0[(i+3)%7]))) for i in range(7)}
  ct['cycle']+=1
 else:ct[packing(G)]+=1
 assert not any(N[i]&N[j] for i,j in G)
 assert all(len(N[i]&N[j])<=1 for i,j in edges)
 B={i for i in A if len(N[i]&C)==2}
 assert B&C and all(tuple(sorted(N[i]&C)) in adj for i in B)
 assert all(not N[i]&C&{u for e in adj if i in e for u in e} for i in C)
 for i in C&B:
  if N[i]<=B:assert len(N[i])==2
 for a in A-B:
  p,=N[a]&C
  for b in (N[p]&C)-{a}:
   sides={min(a,b)<c<max(a,b) for c in C-{a,b}}
   assert len(sides)==1 and b not in N[a]
   outside=C-({a,b}|N[a]|N[b])
   assert any({i,j}<=outside for i,j in G)
   ct['flank']+=1

 M0={(i,j) for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1}
 R=Counter(w for i in A-B for w in N[i]&C)
 for M in subsets(M0):
  assert all(any(set(e)==N[i]&C for i in B) for e in M if set(e)<=C)
  for U in subsets(B):
   U=set(U)
   for S in combinations_with_replacement(sorted(C),2):
    if len(G)==7:
     bad={i for i in C-set(S) if N[i]<=U}
    else:
     bad={i for i in C-set(S) if not N[i]<=B or i in B and N[i]&U}
    r=sum(min(R[c],S.count(c)) for c in set(S))
    double={i for i in bad if i in B and N[i]<=U}
    weak={i for i in bad if not N[i]&U}
    base=11+len(M)+len(U)+r-len(bad)
    gain=max(min(len(weak),2),int(len(bad-double)>=2))
    totals[base+gain]+=1
    if base+gain<16:continue
    if M and any(tuple(sorted(N[i])) not in M for i in U):
     ct['flank minimum']+=1
     continue
    assert len(G)!=7 and base==15 and len(weak)==len(bad)==1
    p,=weak
    assert p in U and len(N[p])==2 and all(len(N[v])==1 for v in N[p])
    assert any(N[i]&U for i in U)
    ct['long arc']+=1
print('diameter graphs',ct['four']+ct['three']+ct['cycle'],'cycle',ct['cycle'],'four',ct['four'],'three',ct['three'])
print('one-center-partner flank tests',ct['flank'])
print('ledgers',sum(totals.values()),'raw maximum',max(totals),'at least 16',sum(totals[i] for i in totals if i>=16))
print('flank minimum',ct['flank minimum'],'long arc',ct['long arc'])
print('unresolved 0')
