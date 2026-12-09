from itertools import combinations
from fractions import Fraction
from functools import lru_cache
from sympy import ZZ, QQ, Poly, CRootOf, Symbol
from sympy.polys.rings import ring


R,w,z=ring("w,z",ZZ)
A=[(0,0),(0,1),(0,2),(1,0),(1,1),(1,2)]
STEPS=[(0,1),(0,2),(1,-2),(1,-1),(1,0),(1,1),(1,2)]
# All breakpoints come from a change of sign or an equality of magnitudes.
cuts={Fraction(0)}
for F,signs in [(A,[1]),(STEPS,[1,-1])]:
    for a,b in F:
        if a and Fraction(-b,a)>0:cuts.add(Fraction(-b,a))
        for c,d in F:
            for e in signs:
                if a!=e*c and Fraction(e*d-b,a-e*c)>0:
                    cuts.add(Fraction(e*d-b,a-e*c))
cuts=sorted(cuts)
assert cuts==list(map(Fraction,[0,'1/2',1,'3/2',2,3,4]))
ORDERS=[]
for j,t in enumerate(cuts):
    q=(t+cuts[j+1])/2 if j+1<len(cuts) else t+1
    ORDERS.append((sorted(range(6),key=lambda i:A[i][0]*q+A[i][1]),
                   sorted(range(7),key=lambda i:abs(STEPS[i][0]*q+STEPS[i][1]))))

def mon(j,i=0,c=1):return {} if not c else {(j,i):c}
def const(c):return mon(0,0,c)
def la(*A):
 r={}
 for a in A:
    for k,v in a.items():r[k]=r.get(k,0)+v
 return {k:v for k,v in r.items() if v}
def sc(A,k):return {m:k*v for m,v in A.items() if k*v}
def su(A,B):return la(A,sc(B,-1))
def mu(A,B):
 r={}
 for (a,b),v in A.items():
  for (c,d),u in B.items():r[a+c,b+d]=r.get((a+c,b+d),0)+v*u
 return {k:v for k,v in r.items() if v}
def sh(A,a,b):return {(a+i,b+j):v for (i,j),v in A.items()}
def poly(F):
 if not F:return R.zero
 a=min(i for i,j in F);b=min(j for i,j in F)
 return R.from_dict(sh(F,-a,-b))
def pgcd(A,B):return A.gcd(B)
def primitive(F):return F.primitive()[1]
def polys(d):
 T=su(d[0],d[1]);S=su(d[0],d[2])
 x=su(mon(0,1),const(1));y=su(mon(0,-1),const(1))
 u=su(mon(0,2),const(1));v=su(mon(0,-2),const(1))
 D=su(mu(y,u),mu(x,v));P=su(mu(T,u),mu(x,S));Q=su(mu(y,S),mu(T,v))
 V=la(mu(d[0],D),P,Q)
 N=su(mu(P,Q),mu(D,su(V,D)));C=su(mu(P,Q),mu(D,D))
 F=[la(su(V,mu(d[i],D)),sc(sh(P,-1,-j),-1),sc(sh(Q,1,j),-1)) for j,i in enumerate(range(3,6))]
 return [poly(x) for x in F+[N]],poly(C)

DS=[la(const(2),mon(j,k,-1),mon(-j,-k,-1)) for j,k in STEPS]
bad=[poly(d) for d in DS]+[poly(su(d,const(1))) for d in DS]+[poly(su(a,b)) for a,b in combinations(DS,2)]
bad += [poly(su(mon(*a),mon(*b))) for a,b in combinations(A,2)]
bad += [z-1,z+1]

def run(contact):
 out=[]
 for h,(order,dsort) in enumerate(ORDERS):
  whole=0;circle=0;killed=0;cont=[];residual=[]
  for inds in combinations(range(7),5 if contact else 6):
   sel=[DS[dsort[i]] for i in reversed(inds)]
   if contact:sel.insert(0,const(1))
   vals=[None]*6
   for i,v in zip(order,sel):vals[i]=v
   FF,C=polys(vals);whole+=1
   if not C:circle+=1;continue
   F=[primitive(f) for f in FF if f]
   if not F:cont.append((inds,'none'));continue
   if any(f.degree()<=0 and f.degree(z)<=0 for f in F):killed+=1;continue
   # Drop an equation's factors that can vanish only in a forbidden configuration.
   for j,f in enumerate(F):
    for B in bad+[C]:
     if not B:continue
     while True:
      g=primitive(pgcd(f,B))
      if g==1:break
      f=f.exquo(g)
    F[j]=primitive(f)
   if any(sum(f.degrees())==0 for f in F):killed+=1;continue
   G=F[0]
   for f in F[1:]:G=primitive(pgcd(G,f))
   if sum(G.degrees()):
    cont.append((inds,str(G)));continue
   # A nonzero resultant yields a necessary nonzero univariate z polynomial.
   unis=[f for f in F if f.degree(w)<=0]
   if unis:
    Z=unis[0].drop(w)
    for f in unis[1:]:Z=Z.gcd(f.drop(w))
   else:
    RRs=[]
    for f in F[1:]:
      rr=F[0].resultant(f)
      if rr:RRs.append(rr)
    if not RRs:
      cont.append((inds,"pivots"));continue
    Z=RRs[0]
    for rr in RRs[1:]:Z=Z.gcd(rr)
   Z=Z.primitive()[1]
   c,fac=Z.factor_list()
   check=Z.ring(c)
   for f,k in fac:check*=f**k
   assert check==Z
   residual.append((inds,fac,F,C))
  assert not cont, ('positive-dimensional or unresolved resultant row',contact,h,cont)
  print('contact' if contact else 'crossing',h,whole,circle,killed,len(residual),flush=True)
  out.extend((h,i,fac,F,C) for i,fac,F,C in residual)
 return out
@lru_cache(maxsize=None)
def field(coeffs):
    t=Symbol('t')
    return QQ.algebraic_field(CRootOf(Poly.from_list(coeffs,t),0))
def specialize(F,S,Rw):
    v={}
    for (i,j),c in F.items():
        v[i]=v.get(i,S.zero)+S(c)*S.unit**j
    return Rw.from_dict({(i,):c for i,c in v.items() if c})
def forbidden_Z(f):
    Z=f.ring.gens[0]
    if f==Z:return True
    assert f.get((0,),0)
    n=f.degree()
    rev=f.ring.from_dict({(n-j,):c for (j,),c in f.items()})
    if f.gcd(rev).degree()==0:return True
    return any(not (Z**m-1).rem(f) for m in range(1,13))

def solveF(contact):
    OUT=run(contact);count=0;vcount=0
    for h,idx,ZZ,F,C in OUT:
        for f,k in ZZ:
            # The only reciprocal possibilities not visibly of too small order.
            if forbidden_Z(f):continue
            coeffs=tuple(f.get((j,),0) for j in range(f.degree(),-1,-1))
            S=field(coeffs);RW,u=ring('u',S)
            D=[specialize(d,S,RW) for d in F]
            if all(not d for d in D):
                raise AssertionError(('all-specialized-zero',contact,h,idx,str(f)))
            G=RW.zero
            for d in D:
                if d:G=G.gcd(d)
            for B in bad+[C]:
                if not G or G.degree()<=0:break
                H=specialize(B,S,RW)
                if not H:
                    G=RW.one;break
                while True:
                    M=G.gcd(H)
                    if not M or M.degree()<=0:break
                    G=G.exquo(M)
            count+=1
            if G.degree()>0:
                print('survivor',contact,h,idx,str(f),G.factor_list(),flush=True)
                vcount+=1
    print('specialized','contact' if contact else 'crossing',count,vcount,flush=True)
    assert not vcount
for contact in (True,False):solveF(contact)
