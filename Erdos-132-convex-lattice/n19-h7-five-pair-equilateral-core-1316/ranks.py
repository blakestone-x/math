"""Exact equilateral obstruction in the five-pair labels."""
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
def check(h,x,flip):
 a,b=(h,x*h) if flip else (x*h,h)
 A=(1,0) if flip else (1,1);B0=(1,1) if flip else (1,0)
 P=exps(A,B0)
 powers=[[ONE,u,sq(u),u*sq(u),sq(sq(u))] for u in [h,x]]
 def term(t):return powers[0][t[0]]*powers[1][t[1]]
 def sign(v):
  if not v:return 0
  i=min(t[0] for t in v);j=min(t[1] for t in v)
  r=sum(k*term((p-i,q-j)) for (p,q),k in v.items())
  return (r.l>0)-(r.h<0)
 p=a*b
 if (1-sq(h)+p).h<=S//8:return 'corner'
 ll=lambda t:root(1-sq(t)/4)
 R=ll(a)+ll(b)-ll(a-b)
 if a>R or b>R:return 'bound'
 # frame P=(0,0), F=(1,0), B=a e, Q=F+b e, U=(1/2,sqrt(3)/2)
 H=(a-b)/2;L=ll(a-b)
 e=H,L;f=L,-H
 B=(a*H,a*L);U=(I(S//2),root(I(3*S))/2)
 X0=-H/2+(2*a-b)/(4*(L+ll(a)))*L,-L/2-(2*a-b)/(4*(L+ll(a)))*H
 Y0=H/2+(2*b-a)/(4*(L+ll(b)))*L,L/2-(2*b-a)/(4*(L+ll(b)))*H
 # X=F - b X0; Y=a Y0.
 dot=lambda x,y:x[0]*y[0]+x[1]*y[1]
 LU=U; RU=(U[0],-U[1])
 K=(1+R)*(I(S//2)-p/(8*(1+ll(a))*(1+ll(b))))/(L+ll(a)+ll(b)-1)
 # Direct low squared lengths and deficits.
 N=[sq(a),sq(a)*dot(Y0,Y0),sq(b),sq(b)*dot(X0,X0)]
 T=[a*(2*dot(e,LU)-a),a*(2*dot(Y0,LU)-a*dot(Y0,Y0)),b*(-2*dot(e,RU)-b),b*(2*dot(X0,RU)-b*dot(X0,X0)),p*K]
 vals=N+[1-u for u in T]
 if any(v>vals[8] for v in vals):return 'bound'
 sub=lambda u,v:(u[0]-v[0],u[1]-v[1])
 vec=sub(U,B)
 g=root(sq(vec[0])+sq(vec[1]))
 D={A:2*dot(e,LU)}
 N=[{exps(A,A):ONE},{exps(A,A):dot(Y0,Y0)},{exps(B0,B0):ONE},{exps(B0,B0):dot(X0,X0)}]
 T=[add(D,N[0],-1),add({A:2*dot(Y0,LU)},N[1],-1),add({B0:-2*dot(e,RU)},N[2],-1),add({B0:2*dot(X0,RU)},N[3],-1),{P:K}]
 if g.l>0:
    c=p/g
    if c.l>=2*S:return 'bound'
    e1=(vec[0]/g,vec[1]/g)
    l1=ll(g-c);l2=ll(g)
    if (l1+l2).l<=0:return None
    tw=(2*g-c)/(4*(l1+l2))
    Z=(e1[0]/2+tw*e1[1],e1[1]/2-tw*e1[0])
    sqZ=dot(Z,Z)
    ZX=2*dot(Z,X0)
    ZQ=-2*dot(Z,e)
    M=[sq(c)*sqZ,sq(c)*sqZ+sq(b)*dot(X0,X0)-c*b*ZX,sq(c)*sqZ+sq(b)-c*b*ZQ,1-2*c*Z[0]+sq(c)*sqZ,1-2*c*Z[0]+sq(c)*sqZ+2*a*c*dot(Z,Y0)]
    if any(v>vals[8] for v in M):return 'bound'
    Z2={exps(P,P):sqZ/sq(g)}
    pz=add({P:2*Z[0]/g},Z2,-1)
    T+=[pz,add(pz,{exps(A,P):2*dot(Z,Y0)/g},-1)]
    N+=[Z2,add(add(Z2,N[3]),{exps(P,B0):ZX/g},-1),add(add(Z2,N[2]),{exps(P,B0):ZQ/g},-1)]
 if any(sign(add(d,T[4],-1))<0 for d in T):return 'bound'
 vals=[sum(v*term(t) for t,v in d.items())for d in N]+[1-sum(v*term(t) for t,v in d.items())for d in T]
 adj=[0]*len(vals)
 for i,vi in enumerate(vals):
  for j in range(i):
   vj=vals[j]
   if vi<vj:k=-1
   elif vj<vi:k=1
   elif i<len(N):k=sign(add(N[i],N[j],-1))
   elif j>=len(N):k=-sign(add(T[i-len(N)],T[j-len(N)],-1))
   else:continue
   if k>0:adj[j]|=1<<i
   if k<0:adj[i]|=1<<j
 ends=(1<<len(vals))-1
 for _ in range(7):
  z=0
  while ends:
   v=ends&-ends;ends-=v;z|=adj[v.bit_length()-1]
  ends=z
 if ends:return 'chain'
 if p.l>S//4:
        X=(-b*X0[0],-b*X0[1]);Y=(a*Y0[0]-1,a*Y0[1])
        Q=(b*H,b*L)
        def test(L):
           if L.h<p.l:return True
           J=p/L
           if J.l>S:return True
           q=(J-L)/2;w=ll(J-L)
           T=(q*U[0]+w*U[1],q*U[1]-w*U[0])
           A=(U[0]+L*T[0]-1,U[1]+L*T[1])
           V=(J*T[0]-1,J*T[1])
           ext=[sq(L),sq(J)]+[dot(sub(Z,O),sub(Z,O)) for Z in [A,V] for O in [(B[0]-1,B[1]),(I(0),I(0)),Q,X,Y]]
           if any(v>R*R for v in ext):return True
           n=0;lo=None
           for u in sorted(vals+ext,key=lambda j:j.h):
              if lo is None or lo<u:n+=1;lo=u
           return n>=8
        if all(test(I(i*S//128,(i+1)*S//128))for i in range(32,128)):return 'AV'
 return None
def go(depth,flip):
 c=Counter();bad=[]
 def visit(box,h):
  k=check(*box,flip)
  if k:c[k]+=1;return
  if h==0:bad.append(box);return
  for sub in product(*[(I(a.l,(a.l+a.h)//2),I((a.l+a.h)//2,a.h)) for a in box]):visit(sub,h-1)
 visit([I(0,S),I(0,S)],depth)
 print('a=h' if flip else 'b=h','depth limit',depth,'leaves',sum(c.values()),sorted(c.items()),'open',len(bad))
 assert not bad and sum(c.values())==(463 if flip else 271)

def corner(w,t):
 p=w*t
 a=root(1-w*(1-t));b=p/a
 ll=lambda t:root(1-sq(t)/4)
 R=ll(a)+ll(b)-ll(a-b)
 H=(a-b)/2;L=ll(a-b)
 e=H,L;f=L,-H
 tx=(2*a-b)/(4*(L+ll(a)))
 ty=(2*b-a)/(4*(L+ll(b)))
 X=(-H/2+tx*L,-L/2-tx*H)
 Y=(H/2+ty*L,L/2-ty*H)
 u=root(I(3*S))/2
 v=((1-t)*(3-sq(a))-t*(2*sq(a)-p))/(4*(u+a*L))
 m=root(I(S//4)+sq(v))
 K=(1+R)*(I(S//2)-p/(8*(1+ll(a))*(1+ll(b))))/(L+ll(a)+ll(b)-1)
 if m<(1+K/2)*t:return 'signed'
 dot=lambda x,y:x[0]*y[0]+x[1]*y[1]
 RU=I(S//2),-u
 if (dot(X,X)<ONE and t/a<m and sq(w*m)<sq(a)*dot(Y,Y)<sq(a)
 and 1-t>(t/a)*(-2*dot(e,RU)-b)
 and ((H+X[0])/2+v*(L+X[1])).l>0
 and K*a<2*dot(X,RU)-b*dot(X,X)):return 'chain'
 return 'bad'

cuts=Counter(corner(I(0,S//8),I(i*S//16,(i+1)*S//16)) for i in range(16))
print('small corner',sorted(cuts.items()))
assert cuts=={'signed':9,'chain':7}
for flip in [True,False]:go(10,flip)

