from collections import defaultdict
from fractions import Fraction as Q
from itertools import product,permutations,combinations
from math import comb
from random import Random
RNG=Random(231)

def gate(x,g):
 if g=='AND':return all(x)
 if g=='OR':return any(x)
 return sum(x)*2>len(x) or (sum(x)*2==len(x) and x[0])

def gp(bits,g,delta,y):
 return sum((delta**sum(e)*(1-delta)**(len(e)-sum(e)) for e in product((0,1),repeat=len(bits)) if gate(tuple(a^b for a,b in zip(bits,e)),g)==y),Q(0))

def poly_trans(x,y,d,match,g,delta):
 n=len(x);a=[None]*(n*d)
 for i,j in enumerate(match):a[j]=x[i//d]
 K=sum(x[i//d] for i in range(len(match),n*d));R=n*d-len(match)
 p=[Q(1)]
 for v in range(n):
  b=a[v*d:(v+1)*d];free=[i for i,t in enumerate(b) if t is None];loc=[Q(0)]*(len(free)+1)
  for z in product((0,1),repeat=len(free)):
   t=b.copy()
   for i,w in zip(free,z):t[i]=w
   loc[sum(z)]+=gp(t,g,delta,y[v])
  q=[Q(0)]*(len(p)+len(loc)-1)
  for i,a0 in enumerate(p):
   for j,b0 in enumerate(loc):q[i+j]+=a0*b0
  p=q
 return p[K]/comb(R,K)

def brute_trans(x,y,d,match,g,delta):
 n=len(x);avail=set(range(n*d))-set(match);s=Q(0);cnt=0
 for tail in permutations(sorted(avail)):
  p=match+tail;a=[0]*(n*d)
  for i,j in enumerate(p):a[j]=x[i//d]
  pr=Q(1)
  for v in range(n):pr*=gp(a[v*d:(v+1)*d],g,delta,y[v])
  s+=pr;cnt+=1
 return s/cnt

checks=0
for n,d,g in [(2,2,'AND'),(2,2,'OR'),(2,3,'MAJ'),(2,4,'MAJ'),(3,2,'OR')]:
 for trial in range(10):
  m=n*d;p=list(range(m));RNG.shuffle(p);match=tuple(p[:RNG.randrange(max(0,m-5),m+1)]);x=tuple(RNG.randrange(2) for _ in range(n));delta=Q(1,7)
  s=Q(0)
  for y in product((0,1),repeat=n):
   a=poly_trans(x,y,d,match,g,delta);b=brute_trans(x,y,d,match,g,delta);assert a==b;s+=a;checks+=1
  assert s==1
print('Exact conditional output law PASS',checks)
# Expander conditional unique-target counts from bivariate DP versus all completions.
checks=0
for n,d in [(2,2),(3,2),(2,3),(4,2)]:
 m=n*d
 for trial in range(25):
  p=list(range(m));RNG.shuffle(p);match=tuple(p[:RNG.randrange(max(0,m-5),m+1)]);S={i for i in range(n) if RNG.randrange(2)};avail=set(range(m))-set(match);U={j//d for i,j in enumerate(match) if i//d in S};K=sum(i//d in S for i in range(len(match),m));R=len(avail)
  pol={(0,0):1}
  for v in range(n):
   r=sum(j//d==v for j in avail);q=defaultdict(int)
   for (a,b),c in pol.items():
    for h in range(r+1):q[a+h,b+int(h>0 and v not in U)]+=c*comb(r,h)
   pol=q
  ans=[Q(pol.get((K,t),0),comb(R,K)) for t in range(n+1)];br=defaultdict(int);cnt=0
  for tail in permutations(sorted(avail)):
   p=match+tail;t=len({j//d for i,j in enumerate(p) if i//d in S}-U);br[t]+=1;cnt+=1
  assert ans==[Q(br[t],cnt) for t in range(n+1)];checks+=1
print('Exact conditional expander occupancy PASS',checks)
# Conditional expectation average for each port candidate, weighted over two input states and all output states.
n,d=2,2;g='OR';delta=Q(1,10);match=(0,);obj=lambda mat:sum(wx*poly_trans(x,y,d,mat,g,delta) for x,wx in [((0,1),Q(3,7)),((0,0),Q(4,7))] for y in product((0,1),repeat=n) if sum(y)>1)
while len(match)<n*d:
 cand=[(obj(match+(j,)),j) for j in range(n*d) if j not in match]
 assert sum(a for a,j in cand)/len(cand)==obj(match)
 val,j=min(cand);assert val<=obj(match);match+=(j,)
print('Exact conditional expectation recursion PASS')
