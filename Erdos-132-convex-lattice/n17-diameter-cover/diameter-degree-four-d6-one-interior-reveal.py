#!/usr/bin/env python3
# Exact integer-directed intervals, no floating point or external dependencies.
from fractions import Fraction as Q
from itertools import combinations
from collections import Counter
D=[(1,0,0),(0,1,0),(0,0,1),(1,1,0),(0,1,1),(1,1,1)]
N=['x','y','z','x+y','y+z','x+y+z']
samples=[(2,4,5),(1,2,4),(4,2,5),(2,1,4),(1,4,2)]
def plus(*vs):return tuple(sum(x) for x in zip(*vs))
def neg(v):return tuple(-x for x in v)
def diff(a,b):return plus(a,neg(b))
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def cl(pol,q):
 out=[]
 for j,p in enumerate(pol):
  r=pol[(j+1)%len(pol)];a,b=dot(p,q),dot(r,q)
  if a>=0:out.append(p)
  if a*b<0:out.append(tuple((x*b-y*a)/(b-a) for x,y in zip(p,r)))
 return out
def poly(ineq):
 C=[(Q(1),Q(0),Q(0)),(Q(0),Q(1),Q(0)),(Q(0),Q(0),Q(1))]
 for q in ineq:
  if q==(0,0,0):return []
  C=cl(C,q)
  if not C:return []
 if len(C)<3:return []
 p=C[0]
 if not any((q[0]-p[0])*(r[1]-p[1])!=(q[1]-p[1])*(r[0]-p[0]) for q,r in combinations(C[1:],2)):return []
 return C
def endpoint(ids,side):
 if side==0:x,y,z=D[:3]
 else:z,y,x=D[:3]
 a,b,c=(D[j] for j in ids)
 return [diff(x,diff(b,a)),diff(y,diff(c,b)),diff(plus(c,z),D[-1])]

from itertools import product
from math import gcd
from functools import lru_cache
O=[x+(0,) for x in D];U=(0,0,0,1)
def scale(a,k):return tuple(x*k for x in a)
def tags(order,c):
 n=4-c
 for a in combinations(order,n):yield a
 for a in combinations(order,n-1):
  for i in range(n):yield a[:i]+(-1,)+a[i:]
def bounds(sig,side,c):
 gap=O[:3] if side==0 else O[:3][::-1]
 x=[O[j] if j>=0 else U for j in sig]
 K=[]
 for i,(a,b) in enumerate(zip(x,x[1:])):
  d=diff(b,a)
  K.append(d)
  K.append(diff(gap[i],d))
 if c:
  T=plus(x[-1],gap[-1]);K.extend((diff(T,O[-1]),diff(T,U)))
 return tuple(K)
def norm(v):
 g=0
 for i in v:g=gcd(g,i)
 return tuple(x//g for x in v) if g else v
def proj(C):
 lo,hi,E=[],[],[]
 for t in C:
  if t[-1]>0:lo.append(t)
  elif t[-1]<0:hi.append(t)
  else:E.append(t[:3])
 for l in lo:
  for h in hi:
   E.append(plus(scale(h,l[-1]),scale(l,-h[-1]))[:3])
 return tuple(sorted(set(map(norm,E))))
@lru_cache(None)
def haspoly(E):return bool(poly(E))
bounded=[U,(44,44,44,-21)]
from math import factorial
import sys
S=1<<45
def ce(p,q=S):return -((-p)//q)
def I(a):
 return a*S,a*S
def add(a,b):return a[0]+b[0],a[1]+b[1]
def negI(a):return -a[1],-a[0]
def sub(a,b):return add(a,negI(b))
def mul(a,b):
 x,y,z,w=a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]
 return min(x,y,z,w)//S,ce(max(x,y,z,w))
def sq(a):
 if a[0]>=0:return a[0]*a[0]//S,ce(a[1]*a[1])
 if a[1]<=0:return a[1]*a[1]//S,ce(a[0]*a[0])
 return 0,ce(max(a[0]*a[0],a[1]*a[1]))
def mul2(a):return 2*a[0],2*a[1]
def cadd(a,b):return add(a[0],b[0]),add(a[1],b[1])
def cmul(a,b):return sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))
def cnorm(a):return add(sq(a[0]),sq(a[1]))
def ok(a):return a[0]<=0<=a[1]
@lru_cache(maxsize=160000)
def trig_1(x,is_sin):
 assert 0<=x and 10*x<=11*S
 low=high=0
 for j in range(8):
  e=2*j+is_sin
  if e==0:
   a=b=S
  else:
   P=x**e;Q0=S**(e-1)*factorial(e);a=P//Q0;b=ce(P,Q0)
  if j%2==0:low+=a;high+=b
  else:
   low-=b
   if j!=7:high-=a
 return low,high
def cs(a):
 l,u=a
 return ((trig_1(u,0)[0],trig_1(l,0)[1]),(trig_1(l,1)[0],trig_1(u,1)[1]))
def cosI(a):
 l,u=a
 return trig_1(u,0)[0],trig_1(l,0)[1]
def interval(C,A,B,j):
 d0=[dot(x,D[j]) for x in C]
 lo=min(d0)*A*S;hi=max(d0)*B*S
 return lo.numerator//lo.denominator,ce(hi.numerator,hi.denominator)

from math import isqrt
from itertools import product
def half(a):return a[0]//2,ce(a[1],2)
def sqrti(a):
 lo=isqrt(max(a[0],0)*S);u=max(a[1],0)*S;r=isqrt(u)
 return lo,r+(r*r<u)
def conj(a):return a[0],negI(a[1])
def eq2(a,b):return ok(sub(a,b))
def below(a,b):return a[0]<=b[1]
def getxy(s,t):
 x=half(add(I(1),sub(s,t)))
 ysq=[sub(s,sq(x)),sub(t,sq(sub(I(1),x))),
      half(half(sub(sub(mul2(add(s,t)),I(1)),sq(sub(s,t)))))]
 lo=max(a[0] for a in ysq);hi=min(a[1] for a in ysq)
 if hi<0:return None
 assert lo<=hi
 return x,sqrti((lo,hi))

def gen():
 for j,ss in enumerate(samples):
  order=sorted(range(6),key=lambda k:dot(ss,D[k]))
  B=[diff(O[v],O[u]) for u,v in zip(order,order[1:])]+bounded
  pa=[(x,bounds(x,0,1)) for x in tags(order,1)]
  qb=[(x,bounds(x,1,1)) for x in tags(order,1)]
  for p,C in pa:
   for q,H in qb:
    if (-1 in p)+(-1 in q)!=1:continue
    if p[0]<0 or q[0]<0:continue
    T=poly(proj(list(C)+list(H)+B))
    if T:yield j,p+(6,),(q+(6,))[::-1],T
def overlap(a,b):return a[0]<=b[1] and b[0]<=a[1]
def below(a,b):return a[0]<=b[1]
def conj(a):return a[0],negI(a[1])

def divid(a,b):
 assert b[0]*b[1]>0
 if b[0]<0:return divid(negI(a),negI(b))
 N=[(a1*S,b1) for a1 in a for b1 in b]
 return min(x//y for x,y in N),max(ce(x,y) for x,y in N)
def from_scaled(A,V,dr):
 B=cmul(A,conj(V))
 return divid(B[0],dr),divid(B[1],dr)
def normdiff(a,b):return cnorm((sub(a[0],b[0]),sub(a[1],b[1])))
def extend(C,A,B,p,q,level,V,dr,O0,A0,A3,internal,unknown):
 # All physical phases have dr>0. Use this conservative branch guard.
 if dr[0]<=0:return -1
 refs=[from_scaled(O0,V,dr),A0,A3]+[from_scaled(N,V,dr) for N in internal]
 chosen=max(refs,key=lambda a:max(a[1][0],-a[1][1]))
 if chosen[1][0]<=0<=chosen[1][1]:return -1
 dims=tuple(ref for ref in refs if ref is not chosen)
 vals=[level(i) for i in range(7)]+[divid(unknown,dr)]
 radius=cnorm(chosen)
 twiceY=mul2(chosen[1])
 twiceX=mul2(chosen[0])
 n=0
 for a,b,c in product(vals,repeat=3):
  x=half(add(I(1),sub(a,b)))
  yy=divid(sub(add(sub(a,c),radius),mul(twiceX,x)),twiceY)
  X=x,yy
  if not overlap(cnorm(X),a):continue
  if not all(any(overlap(normdiff(X,T),l) for l in vals) for T in dims):continue
  n+=1
  if n>=10:return -1
 return 13+n
def half(a):return a[0]//2,ce(a[1],2)


def scaleI(a,k):return a[0]*k,a[1]*k
def bound_large_cluster(a,level,dr,unknown,roP,roQ,p,q):
 # The combinatorial clustering lemmas use length thresholds 1/4 and 3/4.
 if not all(16*level(j)[0]>=9*S for j in (1,3,4,5)):return False
 if not all(16*level(j)[1]<=S for j in (0,2)):return False
 if p[:3]==(0,2,-1) and q[:2]==(6,5) and q[2:] in ((3,1),(4,3)):
  return 16*unknown[0]>=9*dr[1] # only x,z small; two-distance primary clusters
 if 16*unknown[1]>dr[0]:return False
 if max(a(0)[1],a(2)[1])*1000>S:return False
 if 2*cs(a(1))[1][0]<S:return False
 if p==(3,4,5,6) and q==(6,5,-1,2):
  return 4000000*roP[1]<=dr[0] # three small labels near {1,1,2}
 if p[1]==-1 and p[0] in (0,2) and q[:2]==(6,5) and q[2:] in ((3,1),(4,3)):
  return 4000000*roQ[1]<=dr[0] # binary, two-scale binary, or aligned mixed-secondary lemma
 return False
def bound_chamber_one(b,dr,Del,V,O1,roP,roQ,p,q):
 if p==(2,-1,4,6) and q==(6,5,4,3):
  return not below(mul(dr,sq(b(2)[1])),scaleI(roP,4))
 if p not in ((0,1,-1,6),(4,-1,5,6)) or q[:3]!=(6,5,4):return False
 Sn=sq(b(4)[1]);dsn=mul(sq(dr),Sn);Z=sub(dr,roQ);Z=(max(0,Z[0]),max(0,Z[1]))
 G=add(scaleI(mul(mul(Z,dr),Sn),24),scaleI(sq(Z),9))
 if p==(4,-1,5,6):
  return not below(mul(dr,Sn),scaleI(roP,16)) and not below(scaleI(dsn,32),G)
 if not below(mul(dr,Sn),scaleI(roQ,4)):return True
 return False
def bound_chamber_one_extra(a,b,dr,Del,O1,roQ,p,q):
 if p!=(0,1,-1,6) or q[:3]!=(6,5,4):return False
 Sn=sq(b(4)[1]);D2Sn=mul(sq(dr),Sn);Z=sub(dr,roQ);Z=(max(0,Z[0]),max(0,Z[1]))
 G=add(scaleI(mul(mul(Z,dr),Sn),24),scaleI(sq(Z),9))
 cos4,sin4=cs(half(a(0)))
 X=cmul(cmul((negI(O1[0]),negI(O1[1])),conj(Del)),(cos4,sin4))[0]
 R2=sub(add(roQ,scaleI(mul(sq(cos4),dr),4)),scaleI(mul(cos4,X),4))
 return not below(mul(sub(scaleI(D2Sn,36),G),R2),scaleI(mul(D2Sn,dr),36))

def reject(C,A,B,p,q,dep,region):
 @lru_cache(None)
 def a(j):return interval(C,A,B,j)
 @lru_cache(None)
 def b(j):return cs(a(j))
 @lru_cache(None)
 def L(j):
  if j==6:return I(1)
  return mul2(sub(I(1),b(j)[0]))
 ca,sa=b(p[0]);cb,sb=b(q[-1]);cd,sd=b(5)
 A0=sub(I(1),ca),sa;A3=cb,sb
 Del=sub(A3[0],A0[0]),sub(A3[1],A0[1])
 V=sub(cd,I(1)),negI(sd);dr=L(5)
 if not overlap(cnorm(Del),dr):return 0
 A0V=cmul(A0,V)
 O0=sub(A0V[0],Del[0]),sub(A0V[1],Del[1])
 O1=sub(O0[0],V[0]),sub(O0[1],V[1])
 if not below(cnorm(O0),dr):return 1
 if not below(cnorm(O1),dr):return 2
 if not below(cmul(O0,conj(V))[1],I(0)):return 3
 tags=(p,q)
 unknown=None;internal=[]
 for i,j in enumerate([0,3],start=1):
  ci,si=b(j);E=sub(ci,I(1)),negI(si);M=cadd(A0V,cmul(Del,E));internal.append(M)
  if not below(I(0),cmul(M,conj(V))[1]):return 4
  if min(p[i],q[i])>=0:
   if not overlap(mul2(cmul(M,conj(V))[0]),mul(dr,add(I(1),sub(L(p[i]),L(q[i]))))):return 5
  ds=(cnorm(M),cnorm((sub(M[0],V[0]),sub(M[1],V[1]))))
  for k,I0 in enumerate(tags):
   if I0[i]>=0:
    if not overlap(ds[k],mul(dr,L(I0[i]))):return 6+2*(i-1)+k
   else:
    assert unknown is None
    unknown=ds[k]
    # q is reversed: preceding/following squared values exchange order.
    lo,hi=(I0[i-1],I0[i+1]) if k==0 else (I0[i+1],I0[i-1])
    kg,ks=mul(dr,L(lo)),mul(dr,L(hi))
    l,u=max(ds[k][0],kg[0]),min(ds[k][1],ks[1])
    if l>u:return 10
    unknown=l,u
 assert unknown is not None
 vals=[mul(dr,L(j)) for j in range(6)]+[unknown]
 if not any(overlap(cnorm(O0),x) for x in vals):return 11
 if not any(overlap(cnorm(O1),x) for x in vals):return 12
 if region==4 and bound_large_cluster(a,L,dr,unknown,cnorm(O0),cnorm(O1),p,q):return 25
 if region==1:
  if bound_chamber_one(b,dr,Del,V,O1,cnorm(O0),cnorm(O1),p,q):return 26
  if bound_chamber_one_extra(a,b,dr,Del,O1,cnorm(O1),p,q):return 27
 if dep>=23:return extend(C,A,B,p,q,L,V,dr,O0,A0,A3,internal,unknown)
 return -1
def subdiv(C,A,B):
 def dist2(i,j):return sum((x-y)**2 for x,y in zip(C[i],C[j]))
 i,j=max(combinations(range(3),2),key=lambda z:dist2(*z))
 if (B-A)**2>=dist2(i,j)*B*B:
  mid=(A+B)/2
  return ((C,A,mid),(C,mid,B))
 mid=tuple((x+y)/2 for x,y in zip(C[i],C[j]));U=list(C);W=list(C);U[i]=mid;W[j]=mid
 return ((tuple(U),A,B),(tuple(W),A,B))
def area(a,b,c):
 return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
def certify(C,p,q,flags,region,limit=45):
 stack=[((C[0],C[i],C[i+1]),Q(3,5) if flags==(1,1) else Q(1,2),Q(22,21),0)
        for i in range(1,len(C)-1) if area(C[0],C[i],C[i+1])]
 n=maxd=0;why=Counter()
 while stack:
  U,A,B,d=stack.pop();n+=1;maxd=max(maxd,d)
  k=reject(U,A,B,p,q,d,region)
  if k>=0:why[k]+=1;continue
  if d==limit:return n,maxd,why,(U,A,B)
  stack.extend((*x,d+1) for x in subdiv(U,A,B))
 return n,maxd,why,None


def small_cluster_certificates():
 from sympy import Poly,Symbol
 from math import comb
 # No plane six-point set with at most two distances.
 t=Symbol('t'); pp=list(combinations(range(6),2))
 quads=[tuple(pp.index(p) for p in combinations(T,2)) for T in combinations(range(6),4)]
 fac={}
 def pdet(a,b,c,d,e,f):
  x,y,z=2*a,2*b,2*c
  u,v,w=a+b-d,a+c-e,b+c-f
  return x*y*z+2*u*v*w-x*w*w-y*v*v-z*u*u
 for m in range(64):
  P=Poly(pdet(*(t if m>>i&1 else 1 for i in range(6))),t)
  if not P:
   fac[m]=None
  else:
   fac[m]={tuple(g.monic().all_coeffs()) for g,k in P.factor_list()[1]
           if g.count_roots(1,None)>g.count_roots(1,1)}
 F=set().union(*(p for p in fac.values() if p is not None))
 ix={g:i for i,g in enumerate(sorted(F))}
 full=(1<<len(F))-1
 masks={j:(sum(1<<ix[g] for g in v) if v is not None else full) for j,v in fac.items()}
 for n in range(1<<15):
  v=full
  for ids in quads:
   m=sum(((n>>j)&1)<<i for i,j in enumerate(ids))
   v &= masks[m]
   if not v:break
  assert not v
 # Robust binary: no plane four-point set if scaled squared lengths
 # are within 1/50 of either 1 or 4.
 variables=tuple(Symbol('d'+str(i)) for i in range(6))
 pf=Poly(pdet(*variables),*variables)
 for center in product((1,4),repeat=6):
  terms={}
  for powers,coefficient in pf.terms():
   for k in product(*(range(j+1) for j in powers)):
    value=int(coefficient)
    for a,b,d in zip(powers,k,center):value*=comb(a,b)*d**(a-b)
    terms[k]=terms.get(k,0)+value
  const=abs(terms[(0,)*6])
  perturb=sum(Q(abs(value),50**sum(k)) for k,value in terms.items() if any(k))
  assert perturb<const
 print('cluster checks: four eligible two-distance factors, all 32768 patterns excluded; 64 robust binary bounds',flush=True)
 assert len(F)==4

def main():
 small_cluster_certificates()
 t=Counter();counts=Counter();boxes=0;depth=0
 for k,(j,p,q,C) in enumerate(gen(),1):
  if len(sys.argv)>1 and j not in set(map(int,sys.argv[1:])):continue
  if p[0]==q[-1]:
   print('symmetric',k,j,p,q,flush=True);t[j,'sym']+=1;continue
  a=certify(C,p,q,(1,1),j);boxes+=a[0];depth=max(depth,a[1]);counts.update(a[2])
  assert a[-1] is None
  t[j,'done' if a[-1] is None else 'remain']+=1
  print('row',k,j,p,q,a,flush=True)
 if len(sys.argv)==1:
  assert [t[j,'done'] for j in range(5)]==[32,20,15,7,58]
  assert [t[j,'sym'] for j in range(5)]==[10,4,5,1,14]
 print('total',sorted(t.items()),'cells',boxes,'depth',depth,'exclusion types',sorted(counts.items()),flush=True)
if __name__=='__main__':main()
