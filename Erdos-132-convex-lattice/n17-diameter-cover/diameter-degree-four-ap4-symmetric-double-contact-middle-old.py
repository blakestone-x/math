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
def main():
 found=0
 for sig in [-1,1]:
  for j,v in enumerate(L,1):
   h=(1-v-S+sig*s)/(2*(c-C))
   G=(h*h+K(1)/4-2*h*C+S).numer
   X=[(K(0),K(0)),(C,-S),(c,-s),(c,s),(C,S),(h,-K(1)/2),(h,K(1)/2)]
   for f,m in G.factor_list()[1]:
    F=poly(f); roots=F.count_roots(0,Rational(9,100))
    if f==t.numer or roots==0 or not (L[2]-1).numer.rem(f):continue
    def inv(z):
     a,b,g=z.gcdex(f)
     assert g==K.ring.one
     return a
    red=lambda z:z.rem(f)
    emb=lambda z:red(red(z.numer)*inv(red(z.denom)))
    W=[tuple(map(emb,x)) for x in X]
    PP=set(red(ds(W[a],W[b])) for a,b in combinations(range(7),2))
    assert len(PP)==7 and K.ring.zero not in PP
    pal=[]
    seen=set()
    for a,b in combinations(range(7),2):
     z=ds(X[a],X[b]); q=emb(z)
     if q not in seen:pal.append(z);seen.add(q)
    exact=[emb(z) for z in pal]
    if any(not red((W[b][0]-W[a][0])*(W[c][1]-W[a][1])-(W[b][1]-W[a][1])*(W[c][0]-W[a][0])) for a,b,c in triples):
     print(sig,j,f.degree(),roots,"collinear reference triple");continue
    p,t0,Y,P=find_modulus(f,X,pal)
    redp=lambda x:x%p
    ds0=lambda a,b:redp(ds(a,b))
    keep=set()
    tested=0; modular=0
    def ok(Z):
     V={red(ds(Z,p)) for p in W}
     return K.ring.zero not in V and len(V-PP)<=1
    for tri in triples:
     known=set()
     for k in range(7):
      radii=[red(ds(W[k],W[v])) for v in tri]
      if all(d in PP for d in radii):known.add(tuple(exact.index(d) for d in radii))
     for idx in product(range(7),repeat=3):
      if idx in known:continue
      U=tuple(P[i] for i in idx); tested+=1
      Z=coordinates(Y,tri,U,lambda k:pow(k,-1,p),redp)
      if ds0(Z,Y[tri[0]])!=U[0] or len({ds0(Z,V) for V in Y}-set(P))>1:continue
      modular+=1
      T=tuple(exact[i] for i in idx);Z=coordinates(W,tri,T,inv,red)
      if red(ds(Z,W[tri[0]]))==T[0] and ok(Z):keep.add(Z)
    # If fewer than three known incidences, at least five distances are
    # equal to a sole new label. A triple of anchors has circumcenter O;
    # otherwise the five include all of P,Q,O.
    Z=coordinates(W,(0,5,6),(K.ring.zero,)*3,inv,red)
    if ok(Z):keep.add(Z)
    print(sig,j,f.degree(),roots,"prime",p,t0,"tested",tested,"modular",modular,"extra",len(keep),flush=True)
    assert len(keep)<10
    found+=1
 assert found>0
if __name__=="__main__":main()
