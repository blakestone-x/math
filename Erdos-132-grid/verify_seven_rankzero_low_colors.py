
"""Exact dyadic-interval certificates for the five low-color seven-anchor masks."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import gcd, isqrt, lcm
from sys import argv

# Intervals are closed with integral endpoints in units of 2^-precision.
precision=15000
F=1<<precision
class I:
 __slots__=('lo','hi')
 def __init__(self,lo,hi=None):self.lo=lo;self.hi=lo if hi is None else hi
 def __add__(a,b):
  if isinstance(b,int):b=N(b)
  return I(a.lo+b.lo,a.hi+b.hi)
 __radd__=__add__
 def __neg__(a):return I(-a.hi,-a.lo)
 def __sub__(a,b):return a+(-b)
 def __rsub__(a,b):return -a+b
 def __mul__(a,b):
  if isinstance(b,int):return I(a.lo*b,a.hi*b) if b>=0 else I(a.hi*b,a.lo*b)
  if b.hi<=0:return (-a)*(-b) if b.lo else I(0)
  if b.lo>=0:
   l=a.lo*(b.lo if a.lo>=0 else b.hi)
   h=a.hi*(b.lo if a.hi<=0 else b.hi)
  elif a.lo>=0:l=a.hi*b.lo;h=a.hi*b.hi
  elif a.hi<=0:l=a.lo*b.hi;h=a.lo*b.lo
  else:l=min(a.lo*b.hi,a.hi*b.lo);h=max(a.lo*b.lo,a.hi*b.hi)
  return I(l//F,-(-h//F))
 __rmul__=__mul__
 def __truediv__(a,b):
  if isinstance(b,int):
   assert b>0
   return I(a.lo//b,-(-a.hi//b))
  assert b.hi<0 or b.lo>0
  if b.hi<0:return (-a)/(-b)
  es=[(v*F,w) for v in (a.lo,a.hi) for w in (b.lo,b.hi)]
  return I(min(v//w for v,w in es),max(-(-v//w) for v,w in es))
 def square(a):
  if a.hi<0:return (-a).square()
  r=max(a.lo*a.lo,a.hi*a.hi)
  return I(max(0,a.lo)**2//F,-(-r//F))
 def sqrt(a):
  assert a.lo>=0
  return I(isqrt(a.lo*F),isqrt(a.hi*F)+1)
 def small(a,p=80):
  shift=precision-p
  return (a.lo>>shift,-((-a.hi)>>shift))
 def mid(a):return a.lo+a.hi
def N(a):return I(a*F)
def sgn(a,sep):
 if a.lo>0:return 1
 if a.hi<0:return -1
 assert a.hi-a.lo < (F>>sep), ("needs more precision",sep,(a.hi-a.lo).bit_length())
 return 0
def atan_inv(k):
 a=N(0);q=k;n=0
 while q*(2*n+1)<=F:
  den=q*(2*n+1)
  b=I(F//den,-(-F//den))
  a=a+b if n%2==0 else a-b
  n+=1;q*=k*k
 return a+I(-1,1)
def root_ray(m):
 pi=16*atan_inv(5)-4*atan_inv(239)
 x=pi/m;xs=x.square();a=N(1);t=N(1);n=1
 while True:
  t=t*xs/((2*n-1)*(2*n))
  if t.hi<=2:
   a=a+I(-2,2);break
  a=a-t if n%2 else a+t
  n+=1
 return a,(1-a.square()).sqrt()
def two_mul(a,b):
 x,y=a;u,v=b
 return x*u-y*v,x*v+y*u
def scale(r,z):return r*z[0],r*z[1]
def dis(a,b):return (a[0]-b[0]).square()+(a[1]-b[1]).square()
def phi(n):return sum(gcd(j,n)==1 for j in range(1,n+1))
def pp(n):
 for p in range(2,n+1):
  if n%p:continue
  while n%p==0:n//=p
  return p if n==1 else 1
 assert False
def make_geometry(m):
 global precision,F
 d=phi(4*m);dm=4
 for j in range(1,m//2+1):
  q=m//gcd(m,j)
  dm*=pp(q)**(2*d//phi(q))
 e=dm.bit_length()
 sep0=4*d*(e+18)
 sep1=8*d*(e+18)
 sep2=4*d*(e+8*d+22)
 precision=(max(sep0,sep1,sep2) if m<=9 else sep0)+384
 F=1<<precision
 ray=[(N(1),N(0))]
 u=root_ray(m)
 for j in range(1,2*m):ray.append(two_mul(ray[-1],u))
 c=[2*r[0] for r in ray]
 pal=[2-c[2*j] for j in range(1,m//2+1)]
 return d,e,(sep0,sep1,sep2),ray,c,pal
def groups(L,coord,sep):
 L=sorted(L,key=lambda p:p[coord].mid())
 last=None;grp=[]
 for p in L:
  if last is None or sgn(p[coord]-last,sep):
   if grp:yield grp
   grp=[]
  grp.append(p);last=p[coord]
 if grp:yield grp
def dedup(L,sep):
 return [H[0] for G in groups(L,0,sep) for H in groups(G,1,sep)]
def uniq_exact(L,sep):
 R=[]
 for x in sorted(L,key=I.mid):
  if not R or sgn(x-R[-1],sep):R.append(x)
 return R
def roots(c,d,sep):
 delta=c.square()-4*(1-d)
 s=sgn(delta,sep)
 if s<0:return ()
 if s==0:return (c/2,)
 t=delta.sqrt()
 return ((c-t)/2,(c+t)/2)
def anchor_points(ray,c,pal,sep):
 # Precompute all possible one-old ray and two-old circle intersections.
 m=len(ray)//2
 L=[(N(0),N(0))]
 def add(z):
  if sgn(dis(z,(N(0),N(0)))-1,sep):L.append(z)
 for j in range(2*m):
  P=ray[j]
  for a,d in product(set((2*k-j)%(2*m) for k in range(m)),pal):
   for r in roots(c[a],d,sep):
    if sgn(r,sep)>0:add(scale(r,P))
 for j,k in combinations(range(m),2):
  ax,ay=ray[2*j];bx,by=ray[2*k]
  x,y=bx-ax,by-ay
  q=dis(ray[2*j],ray[2*k])
  for d,e in product(pal,repeat=2):
   p=q+d-e;G=4*q*d-p.square()
   g=sgn(G,sep)
   if g<0:continue
   t=G.sqrt() if g else N(0)
   for u in ([t,-t] if g else [t]):
    add((ax+(x*p-y*u)/(2*q),ay+(y*p+x*u)/(2*q)))
 return dedup(L,sep)
def spectrum(z,A,pal,sep):
 return uniq_exact((d for w in A if all(sgn((d:=dis(z,w))-p,sep) for p in pal)),sep)

# All potentially equal interval values are deliberately merged; this relaxes
# the global palette and can never create a false rejection.
def graph_check(P,A,pal,q,seed=None):
 orig=len(P)
 L=[v.small() for v in pal];B=[]
 A0=[tuple(x.small() for x in a) for a in A]
 P0=[tuple(x.small() for x in z) for z in P]
 def coarse(a,b):
  lo=hi=0;f=1<<80
  for (a0,a1),(b0,b1) in zip(a,b):
   x,y=a0-b1,a1-b0
   l=0 if x<=0<=y else min(x*x,y*y);h=max(x*x,y*y)
   lo+=l//f;hi+=-(-h//f)
  return lo,hi
 for z in P0:B.append([coarse(z,a) for a in A0])
 def combine(W):
  R=[]
  for a,b in sorted(W):
   if R and a<=R[-1][1]:R[-1]=(R[-1][0],max(b,R[-1][1]))
   else:R.append((a,b))
  return R
 def nnew(W):
  C=combine(W+L)
  return len(C)-len(L) if len(C)>=len(L) else 0
 assert len(combine(L))==len(L)
 if seed is not None:
  G=[coarse(tuple(t.small() for t in seed),a) for a in A0]
  K=[j for j,b in enumerate(B) if nnew(b+G)<=q]
  P=[P[j] for j in K];B=[B[j] for j in K];P0=[P0[j] for j in K]
 if len(P)<10:return orig,len(P)
 H=[0]*len(P);DD={}
 for j,z in enumerate(P0):
  for i,w in enumerate(P0[:j]):
   v=coarse(z,w)
   if nnew(B[i]+B[j]+[v])<=q:H[i]|=1<<j;H[j]|=1<<i;DD[i,j]=v
 Q=(1<<len(P))-1
 while 1:
  T=Q&~sum(1<<j for j,h in enumerate(H) if (h&Q).bit_count()<9)
  if Q==T:break
  Q=T
 if Q.bit_count()<10:return orig,Q.bit_count()
 IDS=[j for j in range(len(P)) if (Q>>j)&1]
 All=L+[d for j in IDS for d in B[j]]+[v for (i,j),v in DD.items() if (Q>>i)&1 and (Q>>j)&1]
 C=combine(All)
 from bisect import bisect_right
 starts=[a for a,b in C]
 def idx(d):return bisect_right(starts,d[0])-1
 Old=sum({1<<idx(d) for d in L})
 D={ij:1<<idx(v) for ij,v in DD.items() if (Q>>ij[0])&1 and (Q>>ij[1])&1}
 S={j:sum({1<<idx(b) for b in B[j]}) for j in IDS}
 def dfs(q,k,pack,seen):
  if not k:return seen
  while q.bit_count()>=k:
   b=q&-q;q^=b;j=b.bit_length()-1
   cur=pack|S[j]
   for i in seen:cur|=D[i,j]
   if (cur&~Old).bit_count()<=limit:
    found=dfs(q&H[j],k-1,cur,seen+[j])
    if found:return found
  return None
 limit=q
 found=dfs(Q,10,0,[])
 assert not found, ("color clique",[(P[j][0].small(20),P[j][1].small(20)) for j in found] if found else None)
 return orig,Q.bit_count()

def cases(m):
 def can(A):return min(tuple(sorted((sgn*a+t)%m for a in A)) for t in range(m) for sgn in [-1,1])
 return sorted({can(A) for A in combinations(range(m),7)})
def main(m):
 d,e,(sep0,sep1,sep2),ray,c,pal=make_geometry(m)
 M=len(pal);q=8-M
 print("base",m,flush=True)
 O=N(0),N(0)
 central=anchor_points(ray,c,pal,sep0)
 print("anchored pool",m,len(central),flush=True)
 rays=ray[::2]
 meta=[]
 for z in central:
  V=[dis(z,r) for r in rays]
  n=[j for j,v in enumerate(V) if not any(not sgn(v-p,sep0) for p in pal)]
  n.sort(key=lambda j:V[j].mid())
  L=[-1]*m;col=[]
  for j in n:
   if not col or sgn(V[j]-col[-1],sep0):col.append(V[j])
   L[j]=len(col)-1
  zero=not (sgn(z[0],sep0) or sgn(z[1],sep0))
  if zero or min(L)<0:meta.append((z,L,col,zero))
 CC=cases(m)
 assert len(CC)=={7:1,8:1,9:4,10:8,11:20}[m]
 for Aind in CC:
  A=[rays[j] for j in Aind]
  base=[];ub=[];cert=[]
  for z,L,col,zero in meta:
   st={L[j] for j in Aind}
   nhit=-1 in st;st.discard(-1)
   if len(st)>q:continue
   if nhit or zero:
    base.append(z)
    if len(st)>=q-3 and nhit:cert.append((z,[col[j] for j in sorted(st)]))
    else:ub.append(z)
  anchored_result=graph_check(base,A,pal,q)
  eligible=defaultdict(list)
  for j in range(2*m):
   template=tuple(sorted({min((2*k-j)%(2*m),(j-2*k)%(2*m)) for k in Aind}))
   if len(template)<=q:eligible[template].append(j)
  fs=Counter()
  if eligible:
   assert M in [3,4] and all(len(T)==4 for T in eligible)
   profile={T:[c[k] for k in T] for T in eligible}
   def pool(anchor_spectrum,sep):
    ans=[]
    for T,H in profile.items():
     RR=[]
     for a,b in product(H,anchor_spectrum):
      for r in roots(a,b,sep):
       if sgn(r,sep)<=0 or sgn(r-1,sep)==0:continue
       L=[1+r.square()-r*v for v in H]
       if any(not sgn(x-y,sep) for x,y in product(L,pal)):continue
       RR.append(r)
     for r in uniq_exact(RR,sep):
      ans.extend(scale(r,ray[j]) for j in eligible[T])
    return ans
   for z,U in cert:
    extra=pool(U,sep1)
    if extra:
     b=graph_check(base+extra,A,pal,q,z);fs[0]+=1;fs[1]=max(fs[1],b[1])
   pairseeds=defaultdict(list)
   # Distinct radii compatible with no trigger share at least two unknown colors.
   for T,H in profile.items():
    for G in profile.values():
     for (a,b),(v,w) in product(combinations(H,2),combinations(G,2)):
      X,Y=a-b,v-w
      den=Y.square()-X.square()
      if not sgn(den,sep0):continue
      r=Y*(a*Y-X*v)/den;s=X*(a*Y-X*v)/den
      if sgn(r,sep2)<=0 or sgn(s,sep2)<=0 or not sgn(r-1,sep2) or not sgn(s-1,sep2):continue
      LL=[1+r.square()-r*f for f in H]
      LR=[1+s.square()-s*f for f in G]
      if any(not sgn(x-y,sep2) for x,y in product(LL+LR,pal)):continue
      if len(uniq_exact(LL+LR,sep2))<=q:pairseeds[T].append(r)
   for T,RR in pairseeds.items():
    for r in uniq_exact(RR,sep2):
     U=[1+r.square()-r*cc for cc in profile[T]]
     z=scale(r,ray[eligible[T][0]])
     b=graph_check(ub+pool(U,sep2),A,pal,q,z);fs[2]+=1;fs[3]=max(fs[3],b[1])
   raw=sorted(set().union(*map(set,eligible)))
   cap=max(sum(len(J) for T,J in eligible.items() if set(T)<=set(G)) for G in combinations(raw,min(len(raw),q)))
   assert cap+len(ub)<10
   fs[4]=cap+len(ub)
  print("case",m,Aind,anchored_result,len(eligible),dict(fs),flush=True)
for mm in (list(map(int,argv[1:])) or range(7,12)):main(mm)
