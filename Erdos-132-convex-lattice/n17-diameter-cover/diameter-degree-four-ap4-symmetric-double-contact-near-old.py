from sympy import QQ, Poly, Rational, Symbol
from sympy.polys.fields import field
K,t=field('t',QQ);u=Symbol('u')
c,s=(1-t*t)/(1+t*t),2*t/(1+t*t)
C,S=4*c**3-3*c,3*s-4*s**3
L=[4*s*s,4*(2*s*c)**2,4*S*S]
def poly(f):return Poly(f.as_expr().subs(Symbol('t'),u),u,domain=QQ)

from itertools import combinations, product
from sympy import primerange
def ds(a,b):return (a[0]-b[0])**2+(a[1]-b[1])**2
triples=list(combinations(range(7),3))
def coordinates(X,tri,r,inverse,red):
 A,B,C=(X[k] for k in tri)
 x=2*(B[0]-A[0]);y=2*(B[1]-A[1]);z=2*(C[0]-A[0]);w=2*(C[1]-A[1])
 d=inverse(red(x*w-y*z))
 n=lambda V:V[0]*V[0]+V[1]*V[1]
 a=red(n(B)-n(A)+r[0]-r[1]);b=red(n(C)-n(A)+r[0]-r[2])
 return red((a*w-y*b)*d),red((x*b-a*z)*d)
def table_f(f,w,p):
 if not f:return 0
 coeff=[f.get((j,),QQ.zero) for j in range(f.degree()+1)]
 z=0
 for v in reversed(coeff):
  z=(z*w+int(v.numerator)*pow(int(v.denominator),-1,p))%p
 return z
def find_modulus(f,X,pal):
 for p0 in primerange(101,10000):
  p=int(p0)
  for t0 in range(1,p):
   try:
    if table_f(f,t0,p):continue
    def ev(x):
     n=table_f(x.numer,t0,p);d=table_f(x.denom,t0,p)
     return n*pow(d,-1,p)%p
    Y=[tuple(map(ev,x)) for x in X]
    P=list(map(ev,pal))
   except ValueError:continue
   if any(((Y[B][0]-Y[A][0])*(Y[C][1]-Y[A][1])-(Y[B][1]-Y[A][1])*(Y[C][0]-Y[A][0]))%p==0 for A,B,C in triples):continue
   return p,t0,Y,P
 raise AssertionError("no usable small modulus")

from sympy import Dummy
from sympy.polys.rings import ring
def count_for(X,f,j,k):
 def inv(z):
  a,b,g=z.gcdex(f)
  assert g==K.ring.one
  return a
 red=lambda z:z.rem(f)
 emb=lambda z:red(red(z.numer)*inv(red(z.denom)))
 W=[tuple(map(emb,x)) for x in X]
 pal=[];PP=set()
 for a,b in combinations(range(7),2):
  z=ds(X[a],X[b]); q=emb(z)
  if q not in PP:pal.append(z);PP.add(q)
 assert len(PP) in (6,7) and K.ring.zero not in PP
 n=len(pal); unknown=8-n; exact=[emb(z) for z in pal]
 if any(not red((W[b][0]-W[a][0])*(W[c][1]-W[a][1])-(W[b][1]-W[a][1])*(W[c][0]-W[a][0])) for a,b,c in triples):
  print(j,k,"collinear",n,flush=True);return
 p,t0,Y,P=find_modulus(f,X,pal);Pset=set(P)
 redp=lambda x:x%p;ds0=lambda a,b:redp(ds(a,b))
 keep=set(); tested=modular=0
 def ok(Z):
  V={red(ds(Z,p)) for p in W};return K.ring.zero not in V and len(V-PP)<=unknown
 for tri in triples:
  known=set()
  for x in range(7):
   radii=[red(ds(W[x],W[v])) for v in tri]
   if all(d in PP for d in radii):known.add(tuple(exact.index(d) for d in radii))
  for idx in product(range(n),repeat=3):
   if idx in known:continue
   U=tuple(P[i] for i in idx); tested+=1
   Z=coordinates(Y,tri,U,lambda k:pow(k,-1,p),redp)
   if ds0(Z,Y[tri[0]])!=U[0] or len({ds0(Z,V) for V in Y}-Pset)>unknown:continue
   modular+=1
   T=tuple(exact[i] for i in idx);Z=coordinates(W,tri,T,inv,red)
   if red(ds(Z,W[tri[0]]))==T[0] and ok(Z):keep.add(Z)
  # With <3 known incidences, >=5 use at most 2 novel labels:
  # some 3 are equal, giving a circumcenter of three references.
  Z=coordinates(W,tri,(K.ring.zero,)*3,inv,red)
  if ok(Z):keep.add(Z)
 print(j,k,"palette",n,"prime",p,t0,"tested",tested,"modular",modular,"extra",len(keep),flush=True)
 # Count jointly realizable subsets by palette budget, never by modular counts.
 V=sorted(keep,key=str)
 needs=[{red(ds(z,p)) for p in W}-PP for z in V]
 cross={(i,j):{red(ds(V[i],V[j]))}-PP for i in range(len(V)) for j in range(i)}
 best=0
 def join(i,Q,B):
    nonlocal best
    best=max(best,len(Q))
    if len(Q)+len(V)-i<=best:return
    if best>=10:return
    for j in range(i,len(V)):
     if len(Q)+len(V)-j<=best:break
     C=B|needs[j]
     for x in Q:C |= cross[j,x]
     if len(C)<=unknown:join(j+1,Q+[j],C)
 join(0,[],set())
 print("max additional",j,k,best,flush=True)
 assert best<10
def main():
 cnt=0
 for j,l in enumerate(L,1):
  F=(2*S+l-1).numer
  for f,m in F.factor_list()[1]:
   if f==t.numer:continue
   G=poly(f); roots=G.count_roots(0,Rational(9,100))
   if not roots or not (L[2]-1).numer.rem(f):continue
   z=Dummy('tau')
   pp=Poly.from_list(G.monic().all_coeffs(),z,domain=QQ)
   D=QQ.algebraic_field((pp,z));w=D.unit
   def ev(Z):
    def ee(P):
     if not P:return D.zero
     a=D.zero
     for n in range(P.degree(),-1,-1):a=a*w+D.convert(P.get((n,),QQ.zero))
     return a
    return ee(Z.numer)/ee(Z.denom)
   H,y=ring('h',D)
   q=y*y-y*ev(2*C)+ev(K(1)/4+S)
   Fs=q.factor_list()[1]
   assert len(Fs)==2 and all(g.degree()==1 and m==1 for g,m in Fs)
   print("phase",j,f.degree(),roots,flush=True)
   for k,(g,m) in enumerate(Fs):
    b=-g.get((0,),D.zero)/g.get((1,),D.zero)
    h=K.zero
    for c0 in b.to_list():h=h*t+K(c0)
    assert not (h*h-2*C*h+K(1)/4+S).numer.rem(f)
    X=[(K(0),K(0)),(C,-S),(c,-s),(c,s),(C,S),(h,-K(1)/2),(h,K(1)/2)]
    count_for(X,f,j,k)
    cnt+=1
 assert cnt==6
if __name__=="__main__":main()
