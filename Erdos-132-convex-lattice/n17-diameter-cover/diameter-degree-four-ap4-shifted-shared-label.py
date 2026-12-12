#!/usr/bin/env python3
"""Exact phase exclusion of two old nonunit incidences at a reflected AP4 crossing."""
from itertools import combinations
from sympy import QQ, Poly, Rational, Symbol
from sympy.polys.fields import field
K,t=field('t',QQ)
T=Symbol('T')
lo,hi=Rational(0),Rational(9,100)
c,s=(1-t*t)/(1+t*t),2*t/(1+t*t)
C,S=4*c**3-3*c,3*s-4*s**3
L=[4*s*s,16*s*s*c*c,4*S*S]
A=[(C,-S),(c,-s),(c,s),(C,S)]

def poly(f):
    return Poly(f.as_expr().subs(Symbol('t'),T),T,domain=QQ)

def sign_at(f,x,a,b):
    if not x.numer.rem(f):
        return 0
    assert x.denom.rem(f)
    N,D=poly(x.numer),poly(x.denom)
    assert N.count_roots(a,b)==D.count_roots(a,b)==0
    return 1 if N.eval(a)*D.eval(a)>0 else -1


C2=c*c-s*s;S2=2*s*c
C4=C2*C2-S2*S2;S4=2*S2*C2
A=[(C4,-S4),(C2,-S2),(K(1),K(0)),(C2,S2),(C4,S4)]
L=L+[K(1)]
old=lambda h,i:h*h-2*h*A[i][0]+K(5)/4+A[i][1]
def phases(G):
 assert G
 for f,_ in G.factor_list()[1]:
  if f==t.numer or not (L[2]-1).numer.rem(f):continue
  for (l,r),m in poly(f).intervals(eps=Rational(1,10**14),inf=lo,sup=hi):
   yield f,l,r
def physical(h,f,l,r):
 sg=lambda w:sign_at(f,w,l,r)
 return sg(h)>0 and sg(3-4*h*h)>0 and sg(C4-2*h*S4)>0 and sg(1-old(h,4))>=0
from sympy import primerange
from itertools import product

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
from sympy import primerange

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
 if len(PP)>8 or K.ring.zero in PP: print('excluded palette or coincidence',len(PP),flush=True);return
 assert len(PP)>=6
 n=len(pal); unknown=8-n; exact=[emb(z) for z in pal]
 if any(not red((W[b][0]-W[a][0])*(W[c][1]-W[a][1])-(W[b][1]-W[a][1])*(W[c][0]-W[a][0])) for a,b,c in triples):
  print('collinear reference triple',flush=True);return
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


from sympy import oo
from sympy import CRootOf
from sympy.polys.rings import ring
from sympy import Symbol

def radius_roots(f,l,r,ci,si,label):
 P=poly(f)
 n=P.count_roots(-oo,l)
 al=CRootOf(P,n)
 D=QQ.algebraic_field(al)
 V,H=ring('H',D)
 def fieldval(z):
  def eval0(w):
   ans=D.zero
   for k in range(w.degree(),-1,-1):
    ans=ans*D.unit+D.convert(w.get((k,),QQ.zero))
   return ans
  return eval0(z.numer)/eval0(z.denom)
 G=H*H-2*fieldval(ci)*H+fieldval(K(5)/4+si-label)
 factors=G.factor_list()[1]
 assert sum(y.degree()*k for y,k in factors)==2 and all(y.degree()==1 for y,k in factors)
 for y,k in factors:
  root=-y.get((0,),D.zero)/y.get((1,),D.zero)
  h=K(0)
  for cc in root.to_list():h=h*t+K(cc)
  assert not (h*h-2*h*ci+K(5)/4+si-label).numer.rem(f)
  yield h

def main():
 full=[]
 ident=0
 equal_count=0
 for i,j in combinations(range(5),2):
  for a,b in combinations(range(4),2):
   if b==3 and j!=4:continue
   ci,si=A[i];cj,sj=A[j]
   if ci==cj:
    G=(sj-si-L[b]+L[a]).numer
    for f,l,r in phases(G):
     rr=[h for h in radius_roots(f,l,r,ci,si,L[a]) if physical(h,f,l,r)]
     print('equal cosine branch',i,j,a,b,f.degree(),len(rr),flush=True)
     for h in rr:full.append((h,f));equal_count+=1
    continue
   h=(L[b]-L[a]-sj+si)/(2*(ci-cj))
   for f,l,r in phases((old(h,i)-L[a]).numer):
    if physical(h,f,l,r):print('two old',i,j,a,b,f.degree(),flush=True);full.append((h,f))
 for i in range(5):
  ci,si=A[i]
  for a in range(4):
   if a==3 and i!=4:continue
   fam=[('S3',(1+L[2]+si-L[a])/(2*ci))]
   fam += [(f'F{j}',(1+sj)/(2*cj)) for j,(cj,sj) in enumerate(A) if i!=j]
   for label,h in fam:
    G=(old(h,i)-L[a]).numer
    if label=='S3':G=G.gcd((h*h+K(1)/4-L[2]).numer)
    if not G:
     print('identity',i,a,label,flush=True);ident+=1;continue
    for f,l,r in phases(G):
     if not physical(h,f,l,r):continue
     sg=lambda w:sign_at(f,w,l,r)
     if any(sg(old(h,j)-ell)==0 for j in range(5) for b,ell in enumerate(L) if (i,a)!=(j,b)):continue
     print('one old',i,a,label,f.degree(),flush=True);full.append((h,f))
 unique={(h.numer.rem(f),h.denom.rem(f),f):(h,f) for h,f in full}
 assert equal_count==3 and not ident and len(unique)==20
 print('rational rows',len(full),'dedup',len(unique),'equal-cos accepted',equal_count,flush=True)
 for k,(h,f) in enumerate(unique.values()):
  X=[(K(0),K(0)),*A[:4],(h,-K(1)/2),(h,K(1)/2)]
  count_for(X,f,k,f.degree())
if __name__=='__main__':main()
