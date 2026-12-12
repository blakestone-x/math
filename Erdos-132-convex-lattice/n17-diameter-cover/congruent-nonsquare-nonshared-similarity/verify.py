from itertools import product,combinations
from collections import Counter
from functools import lru_cache
perms=[(h,(w[0]+w[1])%2,tuple((i+2*w[i%2]+h*(-1)**(i%2))%4 for i in range(4)))
       for h in (0,1) for w in product((0,1),repeat=2)]
assert len(set(i[2]for i in perms))==8
def images(T):
 return {tuple(sorted(4*(b[i%4] if swap else a[i//4])+
                       (a[i//4] if swap else b[i%4]) for i in T))
         for h,w,a in perms for H,W,b in perms if(h,w)==(H,W) for swap in(0,1)}
Ts=[T for T in combinations(range(16),3)if len({i//4 for i in T})>1 and len({i%4 for i in T})>1]
orbits=[T for T in Ts if T==min(images(T))]
assert set().union(*(images(T)for T in orbits))==set(Ts)
print("congruent mixed triples",len(Ts),"orbits",[(T,len(images(T)))for T in orbits],flush=True)
import sympy as s
u,v=s.symbols("u v")
P=lambda W:s.Poly(W,u,v,domain=s.QQ)
U,V=P(1+u*u),P(1+v*v); Q=U*V
C,D=P(1-u*u),2*P(u)
E,F=P(1-v*v),2*P(v)
A=[(Q,P(0)),(C*V,D*V)]
B=[(E*U,F*U),(C*E-D*F,C*F+D*E)]
A+=[(-x,-y)for x,y in A]
B+=[(-x,-y)for x,y in B]
G=[(x-a,y-b)for a,b in A for x,y in B]
old=[2*(Q+C*V),2*(Q-C*V)]
walls={P(e).monic()for e in (u,u-1,u+1,v,v-1,v+1,u-v,u+v,u*v-1,u*v+1,U,V)}
@lru_cache(None)
def irr(p):return tuple(f.monic()for f,e in p.factor_list()[1]) if p and p.total_degree() else ()
def norm(Z):return Z[0]*Z[0]+Z[1]*Z[1]
def data(T):
 a,b,c=[G[i]for i in T]
 U,V=[(p[0]-a[0],p[1]-a[1])for p in (b,c)]
 e,f=norm(b)-norm(a),norm(c)-norm(a)
 K=2*(U[0]*V[1]-U[1]*V[0])
 if not K:return None
 Kraw=K
 X,Y=e*V[1]-f*U[1],f*U[0]-e*V[0]
 g=X.gcd(Y).gcd(K)
 X,Y,K=[z.exquo(g)for z in (X,Y,K)]
 H=Q*K
 R=[norm((a*K-X,b*K-Y))for a,b in G]+[p*Q*K*K for p in old]
 bad=walls|set(irr(Kraw))|set(irr(X.gcd(Y)))
 strict=set(q for r in R[:16] for z in (r,r-4*H*H)for q in irr(z))
 if not (X or Y)or any(not r or r==4*H*H for r in R[:16]):return ()
 return X,Y,K,H,R,bad,strict
from sympy.polys.polyclasses import ANP
class Field:
    def __init__(self,h):
        self.h=h
        mod=[s.QQ.convert(x) for x in h.all_coeffs()]
        unit=ANP([s.QQ.one],mod,s.QQ)
        self.el=lambda L:ANP([s.QQ.convert(x) for x in L],mod,s.QQ)*unit
        self.z,self.one,self.v=self.el([]),self.el([1]),self.el([1,0])
        self.add=lambda a,b:a+b
        self.sub=lambda a,b:a-b
        self.mul=lambda a,b:a*b
        self.div=lambda a,b:a/b
        self.is_zero=lambda a:not a
        self.intervals=[I for I,e in h.intervals()]
        self.cache={}
    def sign(self,p,i):
        if not p:return 0
        K=tuple(p.to_list()),i
        if K in self.cache:return self.cache[K]
        C=[s.Rational(x) for x in K[0]]
        while True:
            a,b=self.intervals[i]
            A=B=s.Integer(0)
            for c in C:
                V=(A*a,A*b,B*a,B*b)
                A,B=min(V)+c,max(V)+c
            if A>0:self.cache[K]=1;return 1
            if B<0:self.cache[K]=-1;return -1
            assert a<b
            self.intervals[i]=self.h.refine_root(a,b,steps=8)


X1=v**8-s.Rational(72,5)*v**6+s.Rational(106,5)*v**4-s.Rational(64,5)*v**2+s.Rational(9,5)
X2=v**8-s.Rational(64,9)*v**6+s.Rational(106,9)*v**4-8*v**2+s.Rational(5,9)
assert s.expand(s.Rational(5,9)*v**8*X1.subs(v,1/v)-X2)==0
assert s.Poly(X1,v,domain=s.QQ).is_irreducible
Fh=Field(s.Poly(X1,v,domain=s.QQ))
z,o,w=Fh.z,Fh.one,Fh.v
which=[i for i in range(len(Fh.intervals))if Fh.sign(w,i)>0 and Fh.sign(o-w,i)>0]
assert len(which)==1
ii=which[0]
def sg(a):return Fh.sign(a,ii)
from pathlib import Path
from hashlib import sha256
from ast import literal_eval
from sys import argv
import re
receipt=Path(argv[1] if len(argv)>1 else "replay.txt").read_bytes()
assert sha256(receipt).hexdigest()=="6251ee6a1777993e34f2b309ed0999539880f4abf5ed2408f084538fb2cd88c6"
lines=receipt.decode().splitlines()
projected={X1,X2}
physical=[]
for L in lines:
 if L.startswith("physical ("):
  m=re.fullmatch(r"physical (\([^)]*\)) (.*) embedding (\d+) palette 7 new-pool 0",L)
  assert m
  H=s.Poly(s.sympify(m[2]),v,domain=s.QQ).as_expr()
  physical.append((H,int(m[3])))
assert len(physical)==22 and set(physical)=={(X1,1),(X1,2),(X2,0),(X2,3)}
assert len(Fh.intervals)==4 and ii==2
assert len(s.Poly(X2,v).intervals())==4
data_rows=[]
for L in lines:
 if L.startswith("exact fiber"):
  m=re.fullmatch(r"exact fiber (\([^)]*\)) (.*) fiber deg (\d+) palette (\d+) u coeffs (\[.*\])",L)
  assert m
  if s.Poly(s.sympify(m[2]),v,domain=s.QQ).as_expr() in projected:
   assert (m[3],m[4])==("1","7")
   cc=literal_eval(m[5]);assert cc[-1]==("1",)
   data_rows.append((literal_eval(m[1]),m[2],cc[0]))
def eval2(W,S,T):
 A=z
 for (i,j),c in W.terms(): A+=Fh.el([c])*S**i*T**j
 return A
def unit(t):return (o-t*t)/(o+t*t),2*t/(o+t*t)
def d2(A,B):return (A[0]-B[0])**2+(A[1]-B[1])**2
def anNorm(A):return d2(A,(z,z))
live=[]
for T,H,coeffs in data_rows:
 h=s.Poly(H,v,domain=s.QQ)
 c=Fh.el([0])
 assert h.as_expr() in {X1,X2}
 for V in ([w,-w]if h.as_expr()==X1 else [o/w,-o/w]):
  U=z
  for coeff in coeffs: U=U*V+Fh.el([s.Rational(coeff)])
  U=-U
  X,Y,K,H,R,bad,strict=data(T)
  den=eval2(H,U,V)
  if not den:continue
  M=(-eval2(X,U,V)/den,-eval2(Y,U,V)/den)
  if not any(M):continue
  a1,b0=unit(U),unit(V)
  b1=(b0[0]*a1[0]-b0[1]*a1[1],b0[0]*a1[1]+b0[1]*a1[0])
  A=[(i*a[0],i*a[1])for i in (1,-1)for a in ((o,z),a1)]
  B=[(M[0]+i*b[0],M[1]+i*b[1])for i in (1,-1)for b in (b0,b1)]
  if any(sg(d2(a,b))<=0 or sg(4*o-d2(a,b))<=0 for a in A for b in B):continue
  live.append((T,U,V,A,B,M))
assert len(live)==22
def equivalent(S,T):
 _,_,_,A,B,C=S
 _,_,_,AA,BB,CC=T
 P,Q=A+B,set(AA+BB)
 for R,r in ((AA,(z,z)),(BB,CC)):
  for q in R:
   a,b=q[0]-r[0],q[1]-r[1]
   assert a*a+b*b==o
   for sig in (1,-1):
    z0={(r[0]+a*x-sig*b*y,r[1]+b*x+sig*a*y)for x,y in P}
    if z0==Q:return True
 return False
reps=[]; counts=[]
for S in live:
 for i,T in enumerate(reps):
  if equivalent(S,T):
   counts[i]+=1;break
 else:
  reps.append(S);counts.append(1)
print("physical endpoint types",len(reps),"multiplicities",counts)
for T,U,V,A,B,M in reps:
 assert T==(0,1,5) and V==w
 print("representative pin",T,"u",U.to_list(),"v",V.to_list(),"shift",tuple(x.to_list()for x in M))
assert len(reps)==1 and counts==[22]
