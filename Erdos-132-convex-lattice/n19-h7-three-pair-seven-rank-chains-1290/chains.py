"""Seven-rank chains on a trapezoid with an extra occupied junction. Exact intervals in units 2^(-40)."""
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

def check(a,b,g):
 p=a*b
 D=root(1+p)
 ll=lambda x:root(1-sq(x)/4)
 L=ll(a-b);la=ll(a);lb=ll(b);lg=ll(g)
 H=(a+b)/(2*D);k=L/D
 c=root(1-sq(g/(2*D)));s=g/(2*D)
 u=H*c+k*s;v=k*c-H*s
 w=I(S)/(D*c+lg)
 tx=(2*a-b)/(4*(L+la));ty=(2*b-a)/(4*(L+lb))
 xx=I(S//4)+sq(tx);yy=I(S//4)+sq(ty)
 R=la+lb-L
 K=(1+R)*(I(S//2)-p/(8*(1+la)*(1+lb)))/(L+la+lb-1)
 rr=1-p*K
 AP=1-2*a*g*v
 AQ=sq(g)+sq(b)+2*b*g*v
 AX=sq(g)+sq(b)*xx+2*b*g*(v/2-tx*u)
 if any(rr<r for r in [sq(a),sq(b),sq(g),AQ]) or g*(v-2*ty*u)<K*b:return 'bound'
 # H=cos(e), k=sin(e), Ehat=(u,v) in e,f frame; A-F=g(v,-u)
 # X=F-b(e/2+tx*f), Y=a(e/2+ty*f).
 EXd=1-2*b*w*(u/2+tx*v)
 EQd=1-2*b*w*u
 EX=1-p*EXd
 YE=yy+sq(b*w)-2*b*w*(u/2+ty*v)
 PE=1+sq(b*w)-2*b*w*u
 if not sq(a*w)<xx and not (b<a and 2*a*sq(a)<2*g*v+a*K*(4-sq(a))):return 'bad1'
 if not sq(b*w)<YE:return 'bad2'
 if not yy<PE:return 'bad3'
 if not (sq(a)*PE<EX or EXd<K+2*w*a*u-p*sq(w)):return 'bad4'
 if not K<EQd:return 'bad5'
 if not (((sq(b)<AP or 2*D<a*(1+2*K)+b+2*g*v) and b*EXd<2*g*v) or
         (v.l>0 and AQ<EX) or (sq(b)<AX and AX<EX)):return 'bad6'
 if a.l<=2*b.h and 2*b.l<=a.h and not xx<4*YE:return 'bad7'
 return 'chains'
def go(depth):
 stats=Counter(); samples={}
 def visit(B,h):
  status=check(*B)
  if not status.startswith('bad'):
   stats[status]+=1;return
  if not h:
   stats[status]+=1;samples[status]=B;return
  for j in product(*[(I(v.l,(v.h+v.l)//2),I((v.h+v.l)//2,v.h)) for v in B]):visit(j,h-1)
 visit([I(0,S)]*3,depth);print("depth, leaves, reasons:",depth,sum(stats.values()),sorted(stats.items()))
 assert not samples and stats=={"bound":672,"chains":554}
go(8)
