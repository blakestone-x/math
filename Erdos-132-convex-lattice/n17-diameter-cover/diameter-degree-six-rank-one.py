from itertools import product,combinations
P=1009

def s(*A):
 r={}
 for a in A:
  for k,x in a.items():r[k]=(r.get(k,0)+x)%P
 return {k:x for k,x in r.items() if x}
def z(n):return {} if n%P==0 else {0:n%P}
def scale(a,f):return {k:v*f%P for k,v in a.items() if v*f%P}
def sh(a,i):return {k+i:v for k,v in a.items()}
def mul(a,b):
 r={}
 for i,x in a.items():
  for j,y in b.items():r[i+j]=(r.get(i+j,0)+x*y)%P
 return {k:x for k,x in r.items() if x}
def dense(a):return [] if not a else [a.get(k,0) for k in range(min(a),max(a)+1)]
def trim(a):
 while a and a[-1]==0:a.pop()
 return a
def rem(a,b):
 a=a.copy()
 if len(b)==1:return []
 inv=pow(b[-1],-1,P)
 while len(a)>=len(b):
  f=a[-1]*inv%P;k=len(a)-len(b)
  for j,x in enumerate(b):a[j+k]=(a[j+k]-f*x)%P
  trim(a)
 return a
def gcd(a,b):
 while b:a,b=b,rem(a,b)
 return a
def div(a,b):
 a=a.copy();q=[0]*(len(a)-len(b)+1)
 inv=pow(b[-1],-1,P)
 while len(a)>=len(b):
  f=a[-1]*inv%P;k=len(a)-len(b);q[k]=f
  for j,x in enumerate(b):a[j+k]=(a[j+k]-f*x)%P
  trim(a)
 assert not a
 return q
def rembad(a,b):
 if not b:return [1]
 while len(a)>1:
  g=gcd(a,b)
  if len(g)==1:break
  a=div(a,g)
 return a
def pm(a,b):
 r=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):r[i+j]=(r[i+j]+x*y)%P
 return trim(r)
def meet(p,fs):
 r=[1]
 for f in fs:
  if not f:return p
  r=rem(pm(r,f),p)
  if not r:return p
 return gcd(p,r)
from functools import lru_cache
from sympy import ZZ
from sympy.polys.factortools import dup_zz_factor,dup_zz_cyclotomic_poly
from sympy.polys.densearith import dup_mul,dup_rem

def es(*A):
 r={}
 for a in A:
  for k,x in a.items():r[k]=r.get(k,0)+x
 return {k:x for k,x in r.items() if x}
def ez(n):return {} if n==0 else {0:n}
def esc(a,f):return {k:v*f for k,v in a.items() if v*f}
def em(a,b):
 r={}
 for i,x in a.items():
  for j,y in b.items():r[i+j]=r.get(i+j,0)+x*y
 return {k:x for k,x in r.items() if x}
def ed(k):return {0:2,-k:-1,k:-1}
@lru_cache(maxsize=None)
def small_orders(n):
 out=set()
 for i in range(1,6*n+1):
  f=dup_zz_cyclotomic_poly(i,ZZ)
  assert not dup_rem([1]+[0]*(i-1)+[-1],f,ZZ)
  out.add(tuple(f))
 out.update({(1,0,-1,-1,-1,0,1),(1,0,0,-1,-1,-1,0,0,1)})
 return out
@lru_cache(maxsize=None)
def exact_norm(n,g,e,a,b):
 # labels are 0 for unit, otherwise the difference step
 v=ed(e)
 u=es(ez(1),v,esc(ed(a) if a else ez(1),-1))
 w=es(ez(1),v,esc(ed(b) if b else ez(1),-1))
 N=es(em(em(u,w),{-g:1,g:1}),esc(em(u,u),-1),esc(em(w,w),-1),
      esc(em(v,{-2*g:1,0:-2,2*g:1}),-1))
 assert N
 src=list(reversed(dense(N)))
 c,factors=dup_zz_factor(src,ZZ)
 allowed=[1]; replay=[c]
 bad=small_orders(n)
 for f,k in factors:
  for _ in range(k):
   replay=dup_mul(replay,f,ZZ)
   if tuple(f) not in bad:allowed=dup_mul(allowed,f,ZZ)
 assert replay==src
 assert allowed[0]%P and allowed[-1]%P
 return [x%P for x in reversed(allowed)]
def run(B):
 n=max(B); Dp=sorted(set(y-x for x in B for y in B if x<y))
 DS=[s(z(2),{-k:P-1,k:P-1}) for k in Dp]; X=[z(1)]+DS
 allow=7-len(DS)
 labels=[0]+Dp
 vals=[];cnt1=0;total=0
 pairs=list(combinations(B[:4],2)) if allow else [tuple(B[:2])]
 for i,j in pairs:
  Delta={j-i:1,i-j:P-1}
  for e,V in enumerate(DS):
   Z=s(z(1),V)
   for a,b in product(range(len(X)),repeat=2):
    total+=1
    T=s(Z,scale(X[a],-1));U=s(Z,scale(X[b],-1))
    p=s(sh(T,j),scale(sh(U,i),-1));q=s(sh(U,-i),scale(sh(T,-j),-1))
    aa,bb=sorted((labels[a],labels[b]))
    N=exact_norm(n,j-i,Dp[e],aa,bb)
    if len(N)<=1:continue
    cnt1+=1
    Q=[(N,0)]
    for k in B:
     if k==i or k==j:continue
     Vx=s(mul(Z,Delta),scale(sh(p,-k),-1),scale(sh(q,k),-1))
     fs=[dense(s(Vx,scale(mul(d,Delta),-1))) for d in X]
     QN=[]
     for G,miss in Q:
      H=meet(G,fs)
      if len(H)>1:QN.append((H,miss))
      if miss<2*allow and len(H)<len(G):QN.append((div(G,H),miss+1))
     Q=QN
     if not Q:break
    if Q: vals.append((i,j,e,a,b,[(len(g)-1,m,g) for g,m in Q]))
 print(','.join(map(str,B)),total,cnt1,len(vals),flush=True)
 if vals:print(vals[:20],flush=True)
 assert not vals

from math import gcd as integer_gcd
from functools import reduce

def collision_rank(B):
    root=[[int(j==i-1) for j in range(5)] for i in range(6)]
    seen={}; A=[]
    for i,j in combinations(range(6),2):
        d=B[j]-B[i]
        v=[y-x for x,y in zip(root[i],root[j])]
        if d in seen:A.append([(x-y)%P for x,y in zip(v,seen[d])])
        else:seen[d]=v
    h=0
    for j in range(5):
        k=next((k for k in range(h,len(A)) if A[k][j]),None)
        if k is None:continue
        A[h],A[k]=A[k],A[h]
        for k in range(h+1,len(A)):
            u=A[k][j]; v=A[h][j]
            if u:A[k]=[(v*x-u*y)%P for x,y in zip(A[k],A[h])]
        h+=1
    return h

def profiles(B,seen):
    n=len(B)
    if n==6:
        if len(seen) in (6,7) and reduce(integer_gcd,B)==1 and B<=tuple(B[-1]-x for x in reversed(B)) and collision_rank(B)==4:
            yield B
        return
    for x in range(B[-1]+1,32+n):
        V=seen|{x-y for y in B}
        if len(V)<=7:yield from profiles(B+(x,),V)
shapes=list(profiles((0,),set()))
assert sum(len({b-a for a,b in combinations(B,2)})==6 for B in shapes)==4
assert len(shapes)==14
for B in shapes:run(B)
