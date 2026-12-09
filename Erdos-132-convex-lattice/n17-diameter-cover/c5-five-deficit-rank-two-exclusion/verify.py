
from itertools import permutations,combinations,combinations_with_replacement
from collections import Counter,defaultdict
from math import gcd
import sys
JSON='--json' in sys.argv
N17=False

rimranks=[w for w in permutations(range(5)) if w[0]==0 and w[1]<w[-1]]
def add(A,B):return tuple(a+b for a,b in zip(A,B))
def sub(A,B):return tuple(a-b for a,b in zip(A,B))
def norm(R):
 g=0
 for a in R:g=gcd(g,a)
 return tuple(a//g for a in R) if g else R
def clean(Q):
 ans=set()
 for r in Q:
  if not any(r[:-1]):
   if r[-1]<=0:return None
  else:ans.add(norm(r))
 return ans
def feas(Q):
 S=clean(Q)
 if S is None:return False
 while S:
  d=len(next(iter(S)))-1
  p=[sum(t[i]>0 for t in S) for i in range(d)]
  n=[sum(t[i]<0 for t in S) for i in range(d)]
  idx=min((i for i in range(d) if p[i] or n[i]),key=lambda i:(p[i]*n[i]-p[i]-n[i],p[i]*n[i],i))
  P=[];N=[];Z=[]
  for r in S:
   a=r[idx];t=r[:idx]+r[idx+1:]
   if a>0:P.append((a,t))
   elif a<0:N.append((a,t))
   else:Z.append(t)
  for a,p0 in P:
   for b,n0 in N:Z.append(tuple(a*r-b*s for r,s in zip(n0,p0)))
  S=clean(Z)
  if S is None:return False
 return True

def choose(S,N,i=0,L=(),W=(),j=0):
 if i==7:
  T=[(int(a==N[0])+int(b==N[0]),int(a==N[1])+int(b==N[1])) for _,a,b in W]
  x=tuple(T[(i+1)%3][0]*T[(i+2)%3][1]-T[(i+2)%3][0]*T[(i+1)%3][1] for i in range(3))
  if any(x):yield L,W,x
 elif i not in S:
  f=tuple(int(k==j) for k in range(4))
  yield from choose(S,N,i+1,L+(f,),W,j+1)
 else:
  for a,b in combinations_with_replacement(range(i),2):
   yield from choose(S,N,i+1,L+(add(L[a],L[b]),),W+((i,a,b),),j)

def angular(Z,D):
 return [Z[0],sub((0,0,0,D),Z[-1])]+[sub(Z[i],Z[i-1]) for i in range(1,len(Z))]

def constraint(Z,oldrim,W,x):
 out=[0]*7
 for j,(t,a,b) in enumerate(W):
  out[t]+=x[j];out[a]-=x[j];out[b]-=x[j]
 rel=norm(tuple(out[k] for k in oldrim))
 assert len(set(rel))>1
 return rel if next(k for k in rel if k)>0 else tuple(-k for k in rel)


def triple(a,b,c):return min(a,b),max(a,b),c
def anti(F):
 for i,(a,b,c) in enumerate(F):
  for d,e,f in F[:i]:
   if (a,b)==(d,e):
    if c!=f:return False
   elif a<=d and b<=e:
    if c<=f:return False
   elif d<=a and e<=b:
    if f<=c:return False
 return True
def spreads(F,Z):
 out=[]
 U=Z[7]
 mul=lambda r,k:tuple(k*x for x in r)
 for a,b,c in F:
  if c<=b:out.extend([sub(add(Z[a],Z[b]),U), sub(mul(Z[b],44),mul(U,21))])
  if c<=a:out.append(sub(mul(Z[a],44),mul(U,21)))
 for i,(a,b,c) in enumerate(F):
  for d,e,f in F[:i]:
   if a<d and b>e and c<=f:
    out.append(sub(add(Z[a],Z[b]),add(Z[d],Z[e])))
   if d<a and e>b and f<=c:
    out.append(sub(add(Z[d],Z[e]),add(Z[a],Z[b])))
 return out

def trunkF(rim):
 return [triple(rim[(j-1)%5],rim[(j+1)%5],r) for j,r in enumerate(rim)]
def leafopts(L,D,rim,i,a,b,base):
 s=rim.index(i)
 j,k=rim[(s-1)%5],rim[(s+1)%5]
 U=(0,0,0,D)
 Q=[]
 for x,y in {(a,b),(b,a)}:
  for p in range(max(j,x)+1,7):
   for q in range(max(k,y)+1,7):
    FF=[triple(rim[(s-2)%5],y,p),triple(rim[(s+2)%5],x,q)]
    if not anti(base+FF):continue
    c=[sub(add(L[j],L[x]),L[p]),sub(add(L[p],L[y]),U),sub(add(L[k],L[y]),L[q]),sub(add(L[q],L[x]),U)]
    mp=[None]*5
    mp[(s-2)%5]=7
    mp[s]=x;mp[(s+1)%5]=y
    mp[(s-1)%5]=p;mp[(s+2)%5]=q
    Q.append((c,s,x,y,mp,FF))
 return Q
rulers=[h for h in rimranks if anti(trunkF(h))]
assert rulers==[(0,3,2,1,4)]
counts=Counter();curves=[set(),set(),set(),set()]
local=[]
for N in combinations(range(6),2):
 old=tuple(j for j in range(7) if j not in N)
 for h in rulers:
  rim=tuple(old[r] for r in h)
  j=rim.index(old[-1])
  S=set(rim)-{rim[(j-1)%5],rim[(j+1)%5]}
  for L,W,ker in choose(S,N):
   counts["rank2"]+=1
   A,B,C,D=(sum(L[i][j] for i in old) for j in range(4))
   Z=[(D*p-A*s,D*q-B*s,D*r-C*s,3*s) for p,q,r,s in L]
   I=angular(Z,D)
   if N17:
    labels=Z+[(0,0,0,D)]
    mul=lambda r,k:tuple(k*x for x in r)
    I += [sub(mul(Z[0],2816),(0,0,0,21*D))]
    I += [sub(mul(labels[i],44),mul(labels[i+1],21)) for i in range(7)]
   if not feas(I):continue
   counts['ordered']+=1
   I+=[sub(add(Z[a],Z[rim[(i+1)%5]]),(0,0,0,D)) for i,a in enumerate(rim)]
   if not feas(I):continue
   counts['neighbor']+=1
   k=(h,constraint(Z,rim,W,ker))
   curves[0].add(k)
   O=[]
   for i,a,b in W:
    o=[Q for Q in leafopts(Z,D,rim,i,a,b,trunkF(rim)) if feas(I+Q[0])]
    if not o:break
    O.append(o)
   if len(O)!=3:continue
   counts['local']+=1
   curves[1].add(k)
   local.append((I,O,k,Z+[(0,0,0,D)],trunkF(rim),(N,rim,W,L,(A,B,C,D))))
if not JSON:print(counts,[len(S) for S in curves],flush=True)


def mutual(A,B,Z):
  def one(A,B):
   _,s,a,b,_,_=A
   ss=B[1]; hosts=(s-2)%5
   rel=(2*ss+1-2*hosts)%10
   assert rel!=5
   p,q=B[4][s],B[4][(s+1)%5]
   if rel<5:
    return p,q,add(Z[p],Z[a]),sub(Z[q],Z[b])
   else:
    return q,p,add(Z[q],Z[b]),sub(Z[p],Z[a])
  l0,u0,a0,b0=one(A,B);l1,u1,a1,b1=one(B,A)
  sa,sb=A[1],B[1]
  f=[]
  if (sa-sb)%5 in (2,3):
   ha,hb=(sa-2)%5,(sb-2)%5
   ap=A[2] if hb==sa else A[3]
   bp=B[2] if ha==sb else B[3]
  for k in range(max(l0,l1)+1,min(u0,u1)):
   if (sa-sb)%5 in (2,3):f=[triple(ap,bp,k)]
   yield [sub(a0,Z[k]),sub(Z[k],b0),sub(a1,Z[k]),sub(Z[k],b1)],f,k
full=[]
for I,O,k,Z,base,meta in local:
 found=False;more=False
 for a in O[0]:
  for b in O[1]:
   Fab=base+a[5]+b[5]
   if not anti(Fab):continue
   Iab=I+a[0]+b[0]
   if not feas(Iab):continue
   for c in O[2]:
    Fall=Fab+c[5]
    if not anti(Fall):continue
    Iabc=Iab+c[0]
    if not feas(Iabc):continue
    found=True
    L=[]

    for A0,B0 in [(a,b),(a,c),(b,c)]:
     e=[(q,f,z) for q,f,z in mutual(A0,B0,Z) if anti(Fall+f) and feas(Iabc+q)]
     if not e:break
     L.append(e)
    if len(L)!=3:continue
    for r,F0,j0 in L[0]:
     for s,F1,j1 in L[1]:
      if not anti(Fall+F0+F1) or not feas(Iabc+r+s):continue
      for t,F2,j2 in L[2]:
       if anti(Fall+F0+F1+F2) and feas(Iabc+r+s+t+spreads(Fall+F0+F1+F2,Z)):
        more=True
        full.append((meta,(a[1:],b[1:],c[1:]),(j0,j1,j2),Fall+F0+F1+F2,k))
 if found:counts["joint"]+=1;curves[2].add(k)
 if more:counts["all"]+=1;curves[3].add(k)

import json
assert counts==Counter({'rank2':11421,'ordered':2637,'neighbor':1541,'local':84,'joint':51,'all':1}),counts
assert [len(S) for S in curves]==[67,15,13,1]
assert len(full)==1
if JSON:
 print(json.dumps(full[0]))
else:
 print("one rim order",rulers)
 print("rank2 and F gates",sorted(counts.items()))
 print("canonical old-relation charts",*[len(S) for S in curves])
 print("sole fully labeled branch",json.dumps(full[0],separators=(",",":")))
