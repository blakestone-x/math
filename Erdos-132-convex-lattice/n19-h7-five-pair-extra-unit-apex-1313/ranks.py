"""Exact rank obstructions: extra unit side or extra apex at two marked wings."""
from math import isqrt
from collections import Counter
S=2**40
class I:
    def __init__(self,l,h=None):
        self.l=l
        self.h=l if h is None else h
    def __add__(a,b):
        if type(b)==int:b=I(b*S)
        return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-b
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if type(b)==int:b=I(b*S)
        p=a.l*b.l,a.h*b.h,a.l*b.h,a.h*b.l
        return I(min(p)//S,-(-max(p)//S))
    __rmul__=__mul__
    def __truediv__(a,b):
        if type(b)==int:b=I(b*S)
        assert b.l>0
        return a*I(S*S//b.h,-(-S*S//b.l))
    def __lt__(a,b):return a.h<b.l
    def __repr__(a):return str((a.l/S,a.h/S))
def root(a):return I(isqrt(max(0,a.l)*S),isqrt(max(0,a.h)*S)+1)
def sq(a):
    b=a*a
    return I(max(b.l,0),b.h)

from itertools import product

def check(t,z,d,unit):
 h=1-t;r=z*d;s=(1-z)*d
 a=h*r;b=t*s;g=t*r;c=h*s
 if max(a.l,b.l,g.l,c.l)>S:return 'bound'
 p=a*b;D=root(1+p)
 ll=lambda x: root(1-sq(x)/4)
 la=ll(a);lb=ll(b);L=ll(a-b);J=ll(g-c)
 if (la+L).l<=0 or (lb+L).l<=0:return None
 R=la+lb-L
 if R<c or R<a or R<b or R<g or (4*p).l>3*S:return 'bound'
 if (L+la+lb-1).l<=0:return None
 K=(1+R)*(I(S//2)-p/(8*(1+la)*(1+lb)))/(L+la+lb-1)
 K=I(max(K.l,45*S//100),min(K.h,(60*S+99)//100))
 if K.l>K.h:return 'bound'
 tx=(2*a-b)/(4*(L+la));ty=(2*b-a)/(4*(L+lb))
 x=I(S//4)+sq(tx);y=I(S//4)+sq(ty)
 H=(a+b)/(2*D);k=L/D;HH=(g+c)/(2*D);kk=J/D
 u=H*HH-k*kk;v=H*kk+k*HH


 # Homogeneous coefficients in h², ht, t². T denotes deficits.
 O=I(0);A=I(S)
 N=[(A,O,O),(y,O,O),(O,O,A),(A,-2*u,A),(y,-u-2*ty*v,A)]
 M=[(O,O,A),(O,O,x),(A,O,O),(A,-2*u,A),(A,-u-2*tx*v,x)]
 T=[(O,A,-u-2*tx*v),(O,A,-2*u),(O,K,O),(-2*u,A,O),(-u-2*ty*v,A,O)]
 h2=sq(h);t2=sq(t);ht=h*t
 def evalq(B):
  return [a*h2+b*ht+c*t2 for a,b,c in B]
 n,m,f=map(evalq,(N,M,T))
 if any(j<f[2] for j in f):return 'bound'
 J=[sq(z)*j for j in n]+[sq(1-z)*j for j in m]
 vals=[sq(d)*j for j in J]+[1-r*s*j for j in f]
 if unit:
  if any(1-p*K<j for j in vals[:3]+vals[4:10]):return 'bound'
  if not vals[3].l<=S<=vals[3].h:return 'unit'
  # FX < FQ < BC < BY < CY < CQ < CX < XY. FQ<BC by z>1/2.
  if (x.h<S and (t*r-h*r*(u+2*ty*v)).l>0 and (u-2*tx*v).h<0 and h*(1-K)-t*(u+2*tx*v) > O
      and n[2]<n[1] and vals[4]<vals[11]):return 'endpoint'
  # BY < FS < BP < FX < SX < SP < SY < XY.
  if (y.h<S and (h*s-t*s*(u+2*tx*v)).l>0 and (u-2*ty*v).h<0 and t*(1-K)-h*(u+2*ty*v) > O
      and sq(z)*y<sq(1-z) and vals[0]<vals[6] and vals[9]<vals[13]):return 'endpoint'
 else:
  if any(1-p*K<j for j in vals[:10]):return 'bound'
  # Directed edges certify strictly increasing lengths.
  # endpoint chains: QF > FX; CY > BY; BP < CQ < CX < XY; reflected version.
  if (x.h<S and (t*r-h*r*(u+2*ty*v)).l>0 and (u-2*tx*v).h<0 and h*(1-K)-t*(u+2*tx*v) > O
      and (z*(t-2*h*u)-(1-z)*(h*(1-K)-2*t*u)).l>0
      and max(m[0].h,m[1].h)*sq(s).h < min(n[1].l,n[4].l)*sq(r).l
      and max(n[1].h,n[4].h)<n[0].l):return 'endpoint'
  if (y.h<S and (h*s-t*s*(u+2*tx*v)).l>0 and (u-2*ty*v).h<0 and t*(1-K)-h*(u+2*ty*v) > O
      and ((1-z)*(h-2*t*u)-z*(t*(1-K)-2*h*u)).l>0
      and max(n[0].h,n[1].h)*sq(r).h < min(m[1].l,m[4].l)*sq(s).l
      and max(m[1].h,m[4].h)<m[0].l):return 'endpoint'
 v2=vals[13]
 ext=[]
 if not unit and v2.l>0:
  # Additional apex A with AP=D, AS=1.
  R0=z;S0=1-z
  B=(O,O)
  P=(h*R0*H,h*R0*k)
  Y=(h*R0*(H/2+ty*k),h*R0*(k/2-ty*H))
  C=(t*R0*HH,-t*R0*kk)
  F=(O,O)
  Q=(-t*S0*H,-t*S0*k)
  X=(-t*S0*(H/2+tx*k),-t*S0*(k/2-tx*H))
  U=(-h*S0*HH,h*S0*kk)
  dot=lambda a,b:a[0]*b[0]+a[1]*b[1]
  sub=lambda a,b:(a[0]-b[0],a[1]-b[1])
  m0,n0=sub(U,P)
  Vx=D+d*m0;Vy=d*n0
  lam=(v2+p)/(2*v2)
  nu=root((1+p)/v2-sq(lam))
  V=(lam*Vx+nu*Vy,lam*Vy-nu*Vx);W=sub(V,(Vx,Vy))
  def dist(A,Z,Z0):
   T=sub(Z,Z0)
   return 2*dot(A,T)-d*dot(T,T)
  ext=[dist(V,Z,P)-h*t*z*(1-z)*d for Z in [B,C,Y]]+[dist(W,Z,U) for Z in [F,Q,X]]
  ext0=[z*(1-z)*d*j for j in f]
  if any(j<ext0[2] for j in ext):return 'bound'
  vals += [1-d*g for g in ext]
 adj=[0]*21
 def order(L,start=0,scale=1):
  for i,q in enumerate(L):
   for j in range(i):
    if q<L[j]:a,b=i,j
    elif L[j]<q:a,b=j,i
    else:continue
    if scale<0:a,b=b,a
    adj[start+a]|=1<<(start+b)
 if ext:order(ext0+ext,10,-1)
 order(vals)
 order(J)
 def local(B,offset,sign):
  for i,(a,b,c) in enumerate(B):
   for j in range(i):
    m,n,o=B[j]
    u=O if a is m else a-m
    v=O if b is n else b-n
    w=O if c is o else c-o
    if u.l==u.h==0:
     diff=v*h+w*t
     if w.l==w.h==0:diff=v
     if v.l==v.h==0:diff=w
    elif w.l==w.h==0:
     diff=u*h+v*t
     if v.l==v.h==0:diff=u
    else:diff=u*h2+v*ht+w*t2
    if diff.l>0:a0,b0=j,i
    elif diff.h<0:a0,b0=i,j
    else:continue
    if sign<0:a0,b0=b0,a0
    adj[offset+a0]|=1<<(offset+b0)
 order(n);order(m,5);order(f,10,-1)
 local(N,0,1);local(M,5,1);local(T,10,-1)
 mask=(1<<len(vals))-1
 if unit:mask-=1<<3  # PC is a unit side in this branch, not a low pair.
 ends=mask
 for _ in range(7):
  out=0
  while ends:
   b=ends&-ends;ends-=b;out|=adj[b.bit_length()-1]
  ends=out & mask
 if ends:return 'chain'
 return None

def go(unit,depth):
 c=Counter();bad=[]
 def visit(box,h):
    status=check(*box,unit)
    if status:c[status]+=1;return
    if not h:
     c['bad']+=1;bad.append(box);return
    for sub in product(*[(I(a.l,(a.l+a.h)//2),I((a.l+a.h)//2,a.h))for a in box]):visit(sub,h-1)
 visit([I(0,S),I(S//2 if unit else 0,S),I(0,4*S)],depth)
 print('unit' if unit else 'apex','depth limit',depth,'leaves',sum(c.values()),sorted(c.items()),'unresolved',len(bad))
 assert not bad and sum(c.values())==(4712 if unit else 8387)
for unit in (True,False):go(unit,10)

