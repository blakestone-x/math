from itertools import product
from collections import Counter
from random import Random
import time
p=5;q=5;Q=25
A=[[((a%p+b%p)%p)+p*((a//p+b//p)%p) for b in range(Q)] for a in range(Q)]
M=[[((a%p*b%p+2*(a//p)*(b//p))%p)+p*((a%p*(b//p)+(a//p)*b%p)%p) for b in range(Q)] for a in range(Q)]
def powf(a,k):
 r=1
 while k:
  if k&1:r=M[r][a]
  a=M[a][a];k//=2
 return r
N=[(-a%p)%p+p*((- (a//p))%p) for a in range(Q)]
F=[powf(a,q) for a in range(Q)]; C3=[a for a in range(1,Q) if powf(a,3)==1];S=[[M[a][b] for b in range(Q)] for a in C3]
def canon(x):
 r0=next(z for z in x if z); t=min(S,key=lambda row:row[r0]);return tuple(t[z] for z in x)
I=(1,0,0,0,1,0,0,0,1);J=(0,0,1,0,1,0,1,0,0);W=(0,0,1,0,4,0,1,0,0)
def mm0(x,y):
 return tuple(A[A[M[x[3*i]][y[j]]][M[x[3*i+1]][y[3+j]]]][M[x[3*i+2]][y[6+j]]] for i in range(3) for j in range(3))
def mm(x,y):return canon(mm0(x,y))
def inv(x):return canon(tuple(F[x[3*(2-j)+2-i]] for i in range(3) for j in range(3)))
def P(u,v):return (1,N[F[u]],v,0,1,u,0,0,1)
def D(a):return (a,0,0,0,powf(a,q-1),0,0,0,powf(a,Q-1-q))
Ps=[P(u,v) for u in range(Q) for v in range(Q) if A[A[v][F[v]]][powf(u,q+1)]==0]
Cs={canon(D(a)) for a in range(1,Q)}
B={mm(x,y) for x in Ps for y in Cs}
G=B|{mm(mm(x,W),b) for x in Ps for b in B}
print('G',len(G),flush=True);assert len(G)==126000
# generators whole group all P from two noncentral elements and center, generator C and W
# can verify by BFS to guarantee classes partition
pgens=[next(x for x in Ps if x[5]==a) for a in (1,p)];cg=next(a for a in range(2,Q) if len({powf(a,k) for k in range(Q-1)})==Q-1);gens=[canon(x) for x in pgens+[D(cg),W]]
def closure(gs,cap):
 seen={I};stack=[I]
 while stack and len(seen)<=cap:
  x=stack.pop()
  for g in gs:
   y=mm(x,g)
   if y not in seen:seen.add(y);stack.append(y)
 return seen
assert closure(gens,len(G))==G
invs=[inv(g) for g in gens]
unseen=set(G);classes=[]
while unseen:
 x=min(unseen);X={x};stack=[x]
 while stack:
  y=stack.pop()
  for g,h in zip(gens,invs):
   z=mm(mm(g,y),h)
   if z not in X:X.add(z);stack.append(z)
 assert X<=unseen;unseen-=X
 y=x;o=1
 while y!=I:y=mm(y,x);o+=1
 classes.append((o,len(G)//len(X),X));print('class',o,len(G)//len(X),len(X),flush=True)
assert len(classes)==14
# Literal exact witnesses, obtained by deterministic search and replayed here.
a=(7, 7, 2, 17, 5, 5, 1, 21, 18); b=(1, 8, 9, 9, 10, 20, 13, 4, 21)
assert a in G and b in G
L=closure([a,b],2520);assert len(L)==2520 and L<=G and any(o==7 and X&L for o,c,X in classes)
print('A7 literal generators',a,b,'order',len(L),flush=True)
# all cosets index 50, G class checks jointly
counts=[[0]*50 for o,c,X in classes];lookup={x:i for i,(o,c,X) in enumerate(classes) for x in X};unseen=set(G);j=0
while unseen:
 g=min(unseen);cos={mm(g,h) for h in L}; assert len(cos)==2520 and cos<=unseen; unseen-=cos
 for x in cos:counts[lookup[x]][j]+=1
 j+=1
assert j==50
for (o,c,X),co in zip(classes,counts):print('A7 class',o,c,'hist',sorted(Counter(co).items()),'XcapL',len(X&L),flush=True)

# Two L3(2) subgroup-class representatives in the A7 factor.
subgens=[((4,5,9,1,21,16,13,12,18),(2,24,4,22,11,2,12,1,17)), ((16,3,9,23,17,6,17,15,5),(2,9,24,6,4,14,9,11,4))]
conjseen=set()
for i,(a,b) in enumerate(subgens):
 assert a in L and b in L
 U=closure([a,b],168);assert U<=L and len(U)==168 and any(o==7 and X&U for o,c,X in classes)
 assert frozenset(U) not in conjseen
 seen=set()
 for g in L:
  h=inv(g);seen.add(frozenset(mm(mm(g,x),h) for x in U))
  if len(seen)==15:break
 assert len(seen)==15 and not seen&conjseen;conjseen.update(seen)
 print('L3(2) literal generators',a,b,'order',len(U),'conjugate representatives',len(seen),flush=True)
 for o,c,X in classes:
  if o!=7:continue
  unseen=set(G);co=[]
  while unseen:
   g=next(iter(unseen));cos={mm(g,h) for h in U};assert cos<=unseen;unseen-=cos;co.append(len(cos&X))
  print('L'+str(i),'class7 hist',sorted(Counter(co).items()),flush=True)
