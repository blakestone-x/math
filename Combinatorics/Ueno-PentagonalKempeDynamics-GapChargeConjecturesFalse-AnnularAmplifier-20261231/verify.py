from collections import deque
from itertools import combinations,product
from math import comb
from pathlib import Path
from fractions import Fraction
p=Path(__file__).with_name('witness67.txt')
lines=[s.split() for s in p.read_text().splitlines() if s and not s.startswith('#')]
n=int(next(s[1] for s in lines if s[0]=='V')); E={tuple(sorted(map(int,s[1:]))) for s in lines if s[0]=='E'}
assert n==67 and len(E)==195
A=[set() for _ in range(n)]
for a,b in E:A[a].add(b);A[b].add(a)
T={tuple(sorted((a,b,c))) for a,b in E for c in A[a]&A[b]}
assert n-len(E)+len(T)==2
assert all(len(A[a]&A[b])==2 for a,b in E)
# Links are connected 2-regular graphs; triangles form a closed connected surface.
for a in range(n):
 u=A[a];assert u and all(len(A[b]&u)==2 for b in u)
 seen={next(iter(u))};Q=list(seen)
 while Q:
  b=Q.pop()
  S=(A[b]&u)-seen;seen|=S;Q+=list(S)
 assert seen==u
seen={0};Q=[0]
while Q:
 a=Q.pop();S=A[a]-seen;seen|=S;Q+=list(S)
assert len(seen)==n and A[0]==set(range(1,6))
for i in range(1,6):assert A[i]&A[0]=={(i-2)%5+1,i%5+1}
# Remove 0: graph triangulates a disk with induced boundary 1..5.
A=[{v-1 for v in A[u] if v} for u in range(1,n)]; E={tuple(sorted((u-1,v-1))) for u,v in E if u}
seed=tuple(ord(c)-97 for c in next(s[3] for s in lines if s[0]=='C'))
assert len(seed)==66
def proper(x,E):return all(x[u]!=x[v] for u,v in E)
def swaps(x,A):
 for a,b in combinations(range(4),2):
  U={i for i in range(len(x)) if x[i] in (a,b)}
  while U:
   r=U.pop();S={r};Q=[r]
   while Q:
    v=Q.pop();V=A[v]&U;U-=V;S|=V;Q+=list(V)
   y=list(x)
   for v in S:y[v]=a+b-y[v]
   yield tuple(y)
C={seed};Q=[seed]
while Q:
 x=Q.pop();assert proper(x,E) and len(set(x[:5]))==4
 for y in swaps(x,A):
  if y not in C:C.add(y);Q.append(y)
assert len(C)==480
print('Core: 67-vertex sphere, induced pentagonal link, 480 labelled persistent colorings PASS')
# Choose singleton outer colors c,d at nonadjacent positions.
outer=tuple(seed[(i+2)%5] for i in range(5))
j,h=next((j,h) for j in range(5) for h in range(5) if (j-h)%5 in (2,3) and outer.count(outer[j])==outer.count(outer[h])==1)
c,d=outer[j],outer[h]; parity=int(outer[(j-1)%5]!=outer[(j+1)%5])
def pathfill(T,s,t,L):
 # T ordered cyclic list of 3 colors. k plus signs closest to L/2, residue fixed.
 a,b=T.index(s),T.index(t)
 k=min((k for k in range(L+1) if (a+2*k-L)%3==b),key=lambda k:abs(2*k-L))
 w=[s];z=a
 for step in [1]*k+[-1]*(L-k):
  z=(z+step)%3;w.append(T[z])
 return w
def plus(w,T):return sum((T.index(v)-T.index(u))%3==1 for u,v in zip(w,w[1:]))
def build(L):
 assert L%2==parity
 x=list(seed)+list(outer);E2=set(E)
 a=list(range(5));b=list(range(66,71))
 def edge(u,v):E2.add(tuple(sorted((u,v))))
 ks=[];paths=[]
 for i in range(5):
  u,v=a[i],b[i];A1,A2=a[(i+1)%5],b[(i-1)%5]
  assert x[A1]==x[A2];T=sorted(set(range(4))-{x[A1]})
  if i==(j+1)%5:
   t=next(z for z in T if z not in (d,x[u]))
   assert x[u]!=d and x[v]!=d
   w=[x[u] if k%2==0 else t for k in range(L+1)]
   assert w[-1]==x[v]
  elif i==j:
   r=next(z for z in T if z not in (c,d))
   w=pathfill(T,x[u],r,L-1)+[x[v]]
  else:w=pathfill(T,x[u],x[v],L)
  assert len(w)==L+1 and w[0]==x[u] and w[-1]==x[v]
  ks.append(plus(w,T))
  P=[u]+list(range(len(x),len(x)+L-1))+[v];x+=w[1:-1];paths.append(P)
  edge(b[i],b[(i+1)%5]);edge(a[(i+1)%5],b[i])
  for z,z1 in zip(P,P[1:]):edge(z,z1)
  for z in P[1:-1]:edge(z,A1);edge(z,A2)
 assert proper(x,E2) and len(x)==66+5*L
 assert len({x[z] for z in b})==4
 y=x.copy();y[b[j]]=d
 assert proper(y,E2) and len({y[z] for z in b})==3
 # Check local +/- exchanges for each path in the actual constructed seed.
 A2=[set() for _ in x]
 for u,v in E2:A2[u].add(v);A2[v].add(u)
 assert all(A2[z]=={P[i-1],P[i+1],a[(k+1)%5],b[(k-1)%5]} for k,P in enumerate(paths) for i,z in enumerate(P[1:-1],1))
 F=1
 for k in ks:F*=comb(L,k)
 B=len(C)*4**5*2**(4*(L-1))
 return F,B,ks,len(x)
for L in range(5+((5-parity)%2),150,2):
 F,B,ks,N=build(L)
 if F>3*B:
  print('Explicit witness L=%d, V=%d, plus counts=%s'%(L,N,ks))
  print('Full lower =',F,'Nonfull upper =',B)
  print('Full fraction lower =',Fraction(F,F+B),'>3/4')
  break
else:raise AssertionError('explicit computation failed')
print('All exact checks PASS')

# A sharper independent count gives a smaller explicit witness.
from collections import Counter
profile=Counter(x[:5] for x in C)
types=Counter()
for a,mult in profile.items():
 for b in product(range(4),repeat=5):
  if len(set(b))==4 or any(b[i]==b[(i+1)%5] or b[i]==a[(i+1)%5] for i in range(5)):continue
  eq=ne=0;ok=True
  for i in range(5):
   if a[(i+1)%5]!=b[(i-1)%5]:
    if (a[i]!=b[i])!=bool(parity):ok=False;break
   else:
    if a[i]==b[i]:eq+=1
    else:ne+=1
  if ok:types[(eq,ne)]+=mult
assert all(eq+ne<5 for eq,ne in types)
assert sorted(types.items())==[((0,2),480),((0,3),480),((1,2),960),((1,3),480),((2,2),480)]
print('Exact nonfull compatible boundary-type counts:',sorted(types.items()))
for L in range(5+((5-parity)%2),150,2):
 F,B,ks,N=build(L)
 U=(2**L+2*(-1)**L)//3;V=(2**L-(-1)**L)//3
 B=sum(m*U**eq*V**ne for (eq,ne),m in types.items())
 F*=24
 if F>3*B:
  print('Sharper explicit witness L=%d V=%d plus counts=%s'%(L,N,ks))
  print('Full lower =',F,'Nonfull upper =',B)
  print('Full fraction lower =',Fraction(F,F+B),'>3/4')
  break
else:raise AssertionError('sharper bound failed')
print('All exact sharper checks PASS')

