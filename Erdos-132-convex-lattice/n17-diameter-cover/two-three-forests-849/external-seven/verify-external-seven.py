from fractions import Fraction as Q
from math import isqrt
from itertools import combinations
from functools import lru_cache
import sympy as s
z,r=s.symbols('z r'); C=[s.Integer(2),z]; U=[s.Integer(1),z]
for k in range(2,11):C.append(s.expand(z*C[-1]-C[-2]));U.append(s.expand(z*U[-1]-U[-2]))
L=list(map(s.expand,[r*r*(2-C[2*k]) for k in range(1,4)]+[2-C[2*k] for k in range(1,4)]+[r*r+1+r*C[2*k+1] for k in range(4)]))

def iv(a):return (Q(a),Q(a))
def add(a,b):return(a[0]+b[0],a[1]+b[1])
def mul(a,b):
 w=[x*y for x in a for y in b];return(min(w),max(w))
def div(a,b):assert b[0]*b[1]>0;return mul(a,(1/b[1],1/b[0]))
def sqrti(a):
 K=10**18
 return (Q(isqrt(a[0].numerator*K*K//a[0].denominator),K),Q(1+isqrt(a[1].numerator*K*K//a[1].denominator),K))
def ev(P,X):
 out=iv(0)
 for c in s.Poly(P,z).all_coeffs():out=add(mul(out,X),iv(c))
 return out
def numDistinct(V):
 last=None;n=0
 for a,b in sorted(V,key=lambda w:w[1]):
  if last is None or a>last:n+=1;last=b
 return n
def exclude(V):
 if numDistinct(V)>=9:return 'nine'
 if any(V[i][0]>V[7][1] for i in [0,1,2,3,4,5,8,9]):return 'large'
 pass
 return ''
@lru_cache(None)
def roots(h):
 out=[]
 for (a,b),mult in s.polys.polytools.intervals(h,eps=s.Rational(1,10**16)):
  if b<=s.Rational(9,5) or a>=2:continue
  out.append((Q(a),Q(b)))
 return out
@lru_cache(None)
def factors(p):return tuple(s.Poly(f,z).monic().as_expr() for f,n in s.factor_list(p)[1])

def sub(a,b):return (a[0]-b[1],a[1]-b[0])
def neg(a):return (-a[1],-a[0])
def sq(a):return (Q(0) if a[0]<=0<=a[1] else min(a[0]**2,a[1]**2),max(a[0]**2,a[1]**2))
def ov(a,b):return max(a[0],b[0])<=min(a[1],b[1])
def metric(p,q):return add(sq(sub(p[0],q[0])),sq(sub(p[1],q[1])))
def cadd(p,q):return (add(p[0],q[0]),add(p[1],q[1]))
def cmul(p,q):return (sub(mul(p[0],q[0]),mul(p[1],q[1])),add(mul(p[0],q[1]),mul(p[1],q[0])))
def extend(X,W,V):
 assert numDistinct(V)==8
 norm=add(add(iv(1),sq(W)),mul(X,W));a=sqrti(div(mul(sq(W),sub(iv(4),sq(X))),norm));b=sqrti(div(sub(iv(4),sq(X)),norm));rot=lambda c:(neg(sub(iv(1),div(sq(c),iv(2)))),neg(mul(c,sqrti(sub(iv(1),div(sq(c),iv(4)))))))
 A,B=rot(a),rot(b);P=[(iv(0),iv(0))];step=(iv(1),iv(0))
 for j in range(7):P.append(cadd(P[-1],step));step=cmul(step,A if j%2==0 else B)
 vals=[div(v,V[6]) for i,v in enumerate(V) if i!=6];sites=[]
 for A in vals:
  for B in vals:
   xx=div(add(iv(1),sub(A,B)),iv(2));rad=sub(A,sq(xx))
   if rad[1]<0:continue
   yy=sqrti((max(Q(0),rad[0]),rad[1]))
   for Y in [yy,neg(yy)]:
    v=(xx,Y)
    if all(any(ov(metric(v,w),q) for q in vals) for w in P):sites.append(v)
 assert all(not ov(metric(u,v),iv(1)) for i,u in enumerate(sites) for v in sites[:i+1]),(X,W,len(sites))
 return len(sites)

from collections import Counter
for i in range(1,4):
 for j in range(1,4):
  if i==j:continue
  q,v=U[i-1],U[j-1];ls=[s.expand(a.subs(r,q/v)*v**2).cancel().expand() for a in L]; unique=list(dict.fromkeys(ls)); assert len(unique)>=9,(i,j,unique)
  fs={h for a,b in combinations(unique[:9],2) for h in factors(s.expand(a-b))};outs=Counter()
  for h in sorted(fs,key=str):
   for X in roots(h):
    if not s.rem(q-v,h,z):outs['equal']+=1;continue
    V=[ev(t,X) for t in ls]; why=exclude(V)
    if not why and any(not s.rem(ls[k]-ls[7],h,z) for k in range(6)):why='short-path-d'
    if not why:
     count=extend(X,div(ev(q,X),ev(v,X)),V);print('fiber-ratio',i,j,'f=',h,'z=',X,'sites=',count);why='external-'+str(count)
    outs[why]+=1
  print('ratio',i,j,len(fs),sorted(outs.items()),flush=True)
for i in range(6):
 for j in range(6):
  if i==j:continue
  f,g=L[i]-L[8], L[j]-L[9]; w=s.resultant(f,g,r).expand()
  assert w!=0,(i,j)
  fs=factors(w);outs=Counter()
  for h in sorted(fs,key=str):
   for X in roots(h):
    A7=1-C[2*((i%3)+1)]; B7=C[5]; Dis=s.expand(B7**2+4*A7);A=ev(A7,X);B=ev(B7,X);disc=ev(Dis,X)
    if not s.rem(A7,h,z):
     if not s.rem(B7,h,z):outs['no-root']+=1;continue
     candidates=[div(iv(-1),B)]
    else:
     if not s.rem(Dis,h,z):disc=iv(0)
     if disc[1]<0:outs['nonreal']+=1;continue
     assert disc[0]>=0
     W=sqrti(disc); candidates=[div(add(B,mul(iv(sign),W)),mul(iv(2),A)) for sign in [-1,1]]
    for W in candidates:
     if W[1]<=0:outs['nonpositive']+=1;continue
     assert W[0]>0
     if i>=3:W=div(iv(1),W)
     V=[]
     for t in L:
      val=iv(0)
      for coeff in s.Poly(t,r).all_coeffs():val=add(mul(val,W),ev(coeff,X))
      V.append(val)
     if V[j][0]>V[9][1] or V[j][1]<V[9][0]:why='wrong-root'
     elif (not s.rem(f.subs(r,1),h,z)) and W[0]<=1<=W[1]:
      if s.rem(A7,h,z) and s.rem(Dis,h,z):
       Vieta=div(iv(-1),A)
       if i>=3:Vieta=div(iv(1),Vieta)
       assert Vieta[1]<W[0] or Vieta[0]>W[1]
      why='equal'
     else:why=exclude(V)
     if not why:
      count=extend(X,W,V);print('fiber-odd',i,j,'f=',h,'z=',X,'r=',W,'sites=',count);why='external-'+str(count)
     outs[why]+=1
  print('odd',i,j,len(fs),sorted(outs.items()),flush=True)
