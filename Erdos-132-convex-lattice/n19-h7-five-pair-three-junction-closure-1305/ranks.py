"""Nine-site rank obstruction for two marked trapezoids with three junctions."""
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

def check(t,z,d):
 h=1-t;r=z*d;s=(1-z)*d
 a=h*r;b=t*s;g=t*r;c=h*s
 if max(a.l,b.l,g.l,c.l)>S:return 'bound'
 p=a*b;D=root(1+p)
 ll=lambda x: root(1-sq(x)/4)
 la=ll(a);lb=ll(b);lg=ll(g);L=ll(a-b);J=ll(g-c)
 if (la+L).l<=0 or (lb+L).l<=0 or (lg+J).l<=0:return None
 R=la+lb-L
 if R<c or R<a or R<b or R<g or (4*p).l>3*S:return 'bound'
 if (L+la+lb-1).l<=0:return None
 K=(1+R)*(I(S//2)-p/(8*(1+la)*(1+lb)))/(L+la+lb-1)
 K=I(max(K.l,45*S//100),min(K.h,(60*S+99)//100))
 if K.l>K.h:return 'bound'
 tx=(2*a-b)/(4*(L+la));ty=(2*b-a)/(4*(L+lb));tw=(2*g-c)/(4*(J+lg))
 x=I(S//4)+sq(tx);y=I(S//4)+sq(ty);w=I(S//4)+sq(tw)
 H=(a+b)/(2*D);k=L/D;HH=(g+c)/(2*D);kk=J/D
 u=H*HH-k*kk;v=H*kk+k*HH
 def dot(q):return u*(I(S//4)-tw*q)+v*((tw+q)/2)

 # Homogeneous coefficients in h², ht, t². T denotes deficits.
 O=I(0);A=I(S)
 N=[(A,O,O),(y,O,O),(O,O,A),(A,-2*u,A),(y,-u-2*ty*v,A)]
 M=[(O,O,A),(O,O,x),(w,O,O),(w,-2*dot(tx),x),
    (w,-u-2*tw*v,A),(A,O,O),(A,-2*u,A),(A,-u-2*tx*v,x)]
 T=[(O,A,-u-2*tx*v),(O,A,-2*u),(-u-2*tw*v,A,O),
    (-2*dot(ty),A,O),(O,K,O),(-2*u,A,O),(-u-2*ty*v,A,O)]
 h2=sq(h);t2=sq(t);ht=h*t
 def evalq(B):
  return [a*h2+b*ht+c*t2 for a,b,c in B]
 n,m,f=map(evalq,(N,M,T))
 if any(j<f[4] for j in f):return 'bound'
 J=[sq(z)*j for j in n]+[sq(1-z)*j for j in m]
 vals=[sq(d)*j for j in J]+[1-r*s*j for j in f]
 if any(1-p*K<j for j in vals[:13]):return 'bound'
 # Directed edges certify strictly increasing lengths.
 adj=[0]*20
 def order(L,start=0,scale=1):
  for i,q in enumerate(L):
   for j in range(i):
    if q<L[j]:a,b=i,j
    elif L[j]<q:a,b=j,i
    else:continue
    if scale<0:a,b=b,a
    adj[start+a]|=1<<(start+b)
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
 order(n);order(m,5);order(f,13,-1)
 local(N,0,1);local(M,5,1);local(T,13,-1)
 ends=(1<<20)-1
 for _ in range(7):
  out=0
  while ends:
   b=ends&-ends;ends-=b;out|=adj[b.bit_length()-1]
  ends=out
 if ends:return 'chain'
 return None

def go(depth):
 c=Counter();bad=[]
 def visit(box,h):
    status=check(*box)
    if status:c[status]+=1;return
    if not h:
     c['bad']+=1;bad.append(box);return
    for sub in product(*[(I(a.l,(a.l+a.h)//2),I((a.l+a.h)//2,a.h))for a in box]):visit(sub,h-1)
 visit([I(0,S),I(0,S),I(0,4*S)],depth)
 print("depth limit, leaves, bounds, chains, unresolved:",depth,sum(c.values()),c["bound"],c["chain"],len(bad))
 assert not bad and c==dict(bound=1983,chain=1378)
go(9)
