"""Full trapezoid with an additional unit flank. Outward dyadic boxes."""
from math import isqrt
from collections import Counter
from itertools import product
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


ONE=I(S)
def exps(i,j):
 return tuple(a+b for a,b in zip(i,j))
def add(a,b,sign=1):
 c={**a}
 for i,v in b.items():
  if i not in c:c[i]=sign*v
  elif sign==-1 and v is c[i]:del c[i];continue
  else:c[i]=c[i]+sign*v
  if c[i].l==c[i].h==0:del c[i]
 return c
def check(x,y,h,i,j):
 A,B=((0,1),(0,0)) if j else ((0,0),(0,1))
 C,D=exps(A,(1,0)),exps(B,(1,0))
 if i==0:A,B,C,D=C,B,A,D
 else:A,B,C,D=A,D,C,B
 power=[[ONE,u,sq(u)] for u in [x,y]]
 def evalp(t):return power[0][t[0]]*power[1][t[1]]
 a,b,c,d=[evalp(z)*h for z in [A,B,C,D]]
 p=a*b
 LL=root(1+p)
 def vectors(a,b,sgn):
  l=lambda t:root(1-sq(t)/4)
  L=l(a-b);H=(a+b)/(2*LL);k=L/LL
  e=H,k*sgn
  def mid(t):
   return H/2+k*t,sgn*(k/2-H*t)
  X=mid((2*a-b)/(4*(L+l(a))))
  Y=mid((2*b-a)/(4*(L+l(b))))
  return e,X,Y
 e,X,Y=vectors(a,b,1)
 f,Z,_=vectors(c,d,-1)
 def dot(x,y):return x[0]*y[0]+x[1]*y[1]
 tw=dot(X,X); ty=dot(Y,Y); tz=dot(Z,Z)
 def quad(t,v=ONE):return {exps(t,t):v}
 def cross(t,u,v):return {exps(t,u):2*v}
 def dist(t,u,v):return add(add(t,u),v,-1)
 N={'BP':quad(A),'PU':quad(C),'FQ':quad(B),'QX':quad(B,tw),'QZ':quad(D,tz),'PY':quad(A,ty)}
 N.update(BU=dist(N['BP'],N['PU'],cross(A,C,dot(e,f))),YU=dist(N['PY'],N['PU'],cross(A,C,dot(Y,f))),FZ=dist(N['FQ'],N['QZ'],cross(B,D,dot(e,Z))),XZ=dist(N['QX'],N['QZ'],cross(B,D,dot(X,Z))))
 T={'FU':cross(C,B,dot(f,e)),'XU':cross(C,B,dot(f,X)),'YZ':cross(A,D,dot(Y,Z)),'BZ':cross(A,D,dot(e,Z)),'XY':cross(A,B,dot(Y,X))}
 def sign(r):
  if not r:return 0
  u=min(k[0] for k in r);v=min(k[1] for k in r)
  a=sum(val*evalp((s-u,t-v)) for (s,t),val in r.items())
  return 1 if a.l>0 else -1 if a.h<0 else 0
 def ev(r):return sq(h)*sum(v*evalp(k) for k,v in r.items())
 if any(sign(add(r,T['XY'],-1))>0 for k,r in T.items() if k!='XY'):return 'ceil'
 R=1-p+ev(T['XY'])
 T2={k:1-p+ev(v) for k,v in T.items()}
 N2={k:ev(v) for k,v in N.items()}

 V={**N2,**T2}
 if any(R<v for v in V.values()):return 'ceil'
 if i==0 and x.h<S//4:
  # PU < BZ via BU<=R: BU^2-PU^2 > R²-BZ².
  diff=add(add(N['BU'],N['PU'],-1),add(T['XY'],T['BZ'],-1),-1)
  if ty<ONE and V['BP']<V['QX'] and sign(add(N['XZ'],N['QX'],-1))>0 and V['XZ']<V['PU'] and sign(diff)>0 and sign(add(T['YZ'],T['BZ'],-1))>0 and sign(add(T['XY'],T['YZ'],-1))>0:return 'small'
 chain={}
 data={**N,**T}
 for k in V:
  chain[k]=[]
 def addedge(k,j):
  chain[k].append(j)
 for k in V:
  for l in V:
   if k<=l:continue
   if V[k]<V[l]:addedge(l,k)
   elif V[l]<V[k]:addedge(k,l)
   elif (k in T)==(l in T):
    s=sign(add(data[k],data[l],-1))
    if s==1:addedge(k,l)
    if s==-1:addedge(l,k)
 seen={}
 def visit(k):
  if k not in seen:seen[k]=max([visit(l) for l in chain[k]]+[[]],key=len)+[k]
  return seen[k]
 best=max([visit(k) for k in chain],key=len)
 if len(best)>=8:return 'chain'
 if i==1 and j==1 and x.l>S//4 and y.l>S//4 and h.l>S//4:
  rad=root(V['QZ'])
  if rad.l<=0:return
  co=(1+V['QZ']-R)/(2*rad)
  if co.l>S:return 'circle'
  si=root(1-sq(co))
  # sign of W is unresolved; try both.
  for t in [si,-si]:
   m=root(tz)
   if m.l<=0:return
   w0=(co*Z[0]-t*Z[1])/m
   w1=(co*Z[1]+t*Z[0])/m
   Ws=[(LL,I(0)),(a*(-e[0])+LL,-a*e[1]),(LL-c*f[0],-c*f[1]),(LL-a*Y[0],-a*Y[1]),(b*X[0],b*X[1]),(b*e[0],b*e[1])]
   vals=[sq(w0-l)+sq(w1-r) for l,r in Ws]
   if any(R<v for v in vals):continue
   prev=None;n=0
   for v in sorted(vals+list(V.values()),key=lambda v:v.h):
    if prev is None or prev<v:
     prev=v;n+=1
   if n<8:return
  return 'extra'
 return None
def run(i,j,h):
 c=Counter();bad=[]
 def visit(row,t):
  ans=check(*row,i,j)
  if ans:c[ans]+=1;return
  if t==0:
   c['bad']+=1
   bad.append(row)
   return
  for ch in product(*[(I(w.l,(w.l+w.h)//2),I((w.l+w.h)//2,w.h)) for w in row]):visit(ch,t-1)
 visit((I(0,S),)*3,h)
 print(i,j,sum(c.values()),sorted(c.items()),flush=True)
 assert not bad
for i,j in product(range(2),repeat=2):run(i,j,10)
