"""Exact denominator-cleared leaf exclusion for reflected long-middle row 10."""
import sympy as s
from sympy.polys.fields import field
from sympy.polys.domains import QQ
from itertools import combinations
from fractions import Fraction as F
from math import isqrt
Q,x=field('x',QQ);X=s.symbols('x')
ca=(1-x*x)/(1+x*x);sa=2*x/(1+x*x);T=ca-Q(1)/2;d=2*T;W=1-T*T
def I(z):return (Q(z),Q(0))
def A(z,w):return (z[0]+w[0],z[1]+w[1])
def N(z):return (-z[0],-z[1])
def S(z,w):return A(z,N(w))
def M(z,w):return (z[0]*w[0]+W*z[1]*w[1],z[0]*w[1]+z[1]*w[0])
def norm(z):return z[0]*z[0]-W*z[1]*z[1]
def square(z):return M(z,z)
def dot(P,Q):return A(M(P[0],Q[0]),M(P[1],Q[1]))
def dif(P,Q):return [S(P[0],Q[0]),S(P[1],Q[1])]
def dist(P,Q):U=dif(P,Q);return dot(U,U)
C=(Q(0),Q(1)); B=A(M(C,I(ca)),I(T*sa)); b=S(I(T*ca),M(C,I(sa)))
h=S(C,I(sa)); P=[h,I(-QQ(1,2))];O=[I(0),I(0)]
V=[[C,I(-T)],[B,N(b)],[B,b],[C,I(T)]]
old=[dist(V[0],V[1]),dist(V[1],V[2]),dist(V[0],V[2]),dist(V[0],V[3]),dist(P,V[1]),dist(P,V[2]),I(1)]
assert old[5]==dot(P,P)
assert old[0]==I(1-d)
assert old[4]==M(I(d+2),old[0])
SCALE=10**30
def iv(x): return (F(x),F(x))
def va(a,b): return (a[0]+b[0],a[1]+b[1])
def vn(a): return (-a[1],-a[0])
def vs(a,b): return va(a,vn(b))
def vm(a,b):
 c=[x*y for x in a for y in b];return (min(c),max(c))
def vz(a):return a[0]<=0<=a[1]
def vd(a,b):
 assert not vz(b)
 c=[x/y for x in a for y in b];return (min(c),max(c))
def vt(a):
 assert a[1]>=0
 t=[isqrt((max(F(0),p)*SCALE**2).numerator//(max(F(0),p)*SCALE**2).denominator) for p in a]
 return (F(t[0],SCALE),F(t[1]+1,SCALE))
def vp(a):return (F(0),max(x*x for x in a)) if vz(a) else vm(a,a)
def vx(a,b):return a[0]>b[1] or b[0]>a[1]
def vdist(P,Q):return va(vp(vs(P[0],Q[0])),vp(vs(P[1],Q[1])))
def root_box(interval,i,j,l,m):
 x=tuple(F(int(z.p),int(z.q)) for z in interval)
 cx=vd(vs(iv(1),vp(x)),va(iv(1),vp(x))); sx=vd(vm(iv(2),x),va(iv(1),vp(x)))
 T=vs(cx,iv(F(1,2))); C=vt(vs(iv(1),vp(T))); h=vs(C,sx)
 B=va(vm(C,cx),vm(T,sx)); b=vs(vm(T,cx),vm(C,sx))
 V=[[C,vn(T)],[B,vn(b)],[B,b],[C,T]]
 P=[h,iv(F(-1,2))];Q=[h,iv(F(1,2))]
 d=vm(iv(2),T)
 xt=vd(x,vt(va(iv(1),vp(x))))
 s3=vs(vm(iv(3),xt),vm(iv(4),vm(xt,vp(xt))))
 if d[1]<=vm(iv(2),s3)[0]:return "b<=a"
 L=[vdist(V[0],V[1]),vdist(V[1],V[2]),vdist(V[0],V[2]),vdist(V[0],V[3]),vdist(P,V[1]),vdist(P,V[2]),iv(1)]
 U=[vs(V[i][k],V[0][k]) for k in range(2)]; W=[vs(V[j][k],V[0][k]) for k in range(2)]
 den=vm(iv(2),vs(vm(U[0],W[1]),vm(U[1],W[0])))
 g,hx=vs(iv(1),L[l]),vs(iv(1),L[m])
 R=[vd(vs(vm(g,W[1]),vm(hx,U[1])),den),vd(vs(vm(U[0],hx),vm(W[0],g)),den)]
 if vx(vdist(R,V[0]),iv(1)):return "conjugate norm"
 if R[0][0]>=h[1] or R[0][1]<=0 or R[1][0]>=F(1,2) or R[1][1]<=0:return "outside leaf region"
 lens=[vdist(R,P0) for P0 in [list(map(iv,[0,0])),*V,P,Q]]
 if any(z[0]>1 for z in lens):return "diameter"
 U=[z for z in lens if all(vx(z,t) for t in L)]
 if any(vx(z,w) for i,z in enumerate(U) for w in U[i+1:]):return "two unseen squares"
 raise AssertionError(("uncleared root",interval,i,j,l,m))

ord=[0,4,1,2,5,3,6]
def rule(i,j,t,w):
 u,v=dif(V[i],V[0]),dif(V[j],V[0])
 g,h=S(I(1),old[t]),S(I(1),old[w])
 den=M(I(2),S(M(u[0],v[1]),M(u[1],v[0])))
 R=[S(M(g,v[1]),M(h,u[1])),S(M(u[0],h),M(v[0],g))]
 F=S(dist(R,[M(den,k) for k in V[0]]),square(den))
 f=s.Poly(norm(F).numer.as_expr(),X).primitive()[1];assert not f.is_zero
 while f.eval(0)==0:f=f.exquo(s.Poly(X,X))
 intervals=s.intervals(f,eps=s.Rational(1,10**12),inf=0,sup=s.Rational(18,100))
 reasons=[root_box(G,i,j,t,w) for G,m0 in intervals]
 print(i,j,t,w,f.degree(),len(intervals),",".join(reasons),flush=True)
 return len(intervals)
p=[0,4,5,6];n=0; roots=0
for i,j in combinations(range(1,4),2):
 for t,w in combinations(ord[:-1],2):
  t,w=w,t
  if ord.index(t)<=ord.index(p[3-i]) or ord.index(w)<=ord.index(p[3-j]):continue
  roots+=rule(i,j,t,w);n+=1
assert n==17 and roots==5
print("PASS rules/isolated roots",n,roots)
