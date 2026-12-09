"""Exact rank-two degree-five monotone point obstruction (Python / SymPy)."""
from functools import lru_cache
from sympy import ZZ,QQ,Poly,Symbol,Rational,Dummy
from sympy.polys.rings import ring
R,w,z=ring('w,z',ZZ)
from fractions import Fraction as Q
from itertools import combinations
from math import lcm
from collections import Counter
from argparse import ArgumentParser
D=[tuple(int(j<=k<i) for k in range(4)) for i in range(1,5) for j in range(i)]
N=[tuple(x-y for x,y in zip(a,b)) for a,b in combinations(D,2)]
def rref(a,b):
 R=list(map(lambda x:list(map(Q,x)),[a,b]));k=0;piv=[]
 for j in range(4):
  i=next((i for i in range(k,2) if R[i][j]),None)
  if i is None:continue
  R[i],R[k]=R[k],R[i]
  p=R[k][j];R[k]=[x/p for x in R[k]]
  for i in range(2):
   if i!=k:
    c=R[i][j];R[i]=[x-c*y for x,y in zip(R[i],R[k])]
  k+=1;piv.append(j)
 return tuple(map(tuple,R)) if k==2 else None,piv
def plus(a,b):return (a[0]+b[0],a[1]+b[1])
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def dot(a,b):return a[0]+a[1]*b
def templates():
 uniq={}
 for a,b in combinations(N,2):
  rr,p=rref(a,b)
  if rr is not None:uniq[rr]=p
 tr=Counter();out=[]
 for R,piv in uniq.items():
  I=[i for i in range(4) if i not in piv];B=[]
  for i in range(4):
   if i in I:B.append((Q(I[0]==i),Q(I[1]==i)))
   else:B.append(tuple(-R[piv.index(i)][j] for j in I))
  U=[(Q(0),Q(0))]
  for y in B:U.append(plus(U[-1],y))
  F=sorted({sub(a,b) for b,a in combinations(U,2)})
  if len(F)>7 or (0,0) in F:continue
  breaks=sorted({Q(0)}|{(-i/j) for i,j in B+list(map(lambda p:sub(*p),combinations(F,2))) if j and -i/j>0})
  M=lcm(*(x.denominator for a in U for x in a))
  buckets=[]
  for k,a in enumerate(breaks):
   b=breaks[k+1] if k+1<len(breaks) else None
   t=(a+b)/2 if b is not None else a+1
   if any(dot(u,t)<=0 for u in B):continue
   W=sorted(F,key=lambda p:dot(p,t))
   out.append((len(F),tuple(tuple(int(M*x) for x in y) for y in U),tuple(tuple(int(M*x) for x in y) for y in W),M,a,b))
   buckets.append((a,b))
  if buckets:tr[len(F)]+=1
 return out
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

def recon(A,d):
    a,b=[mon(*u) for u in A],[mon(-i,-j) for i,j in A]
    ids=[i for i in range(5) if d[i] is not None]
    i,j,k=ids[:3]
    t,v=su(d[i],d[j]),su(d[i],d[k])
    p1,q1=su(b[j],b[i]),su(a[j],a[i])
    p2,q2=su(b[k],b[i]),su(a[k],a[i])
    D=su(mu(p1,q2),mu(q1,p2))
    U=su(mu(t,q2),mu(q1,v)); V=su(mu(p1,v),mu(t,p2))
    T=la(mu(d[i],D),mu(U,b[i]),mu(V,a[i]))
    N=su(mu(U,V),mu(D,su(T,D)))
    C=su(mu(U,V),mu(D,D))
    E=[la(T,sc(mu(U,b[j]),-1),sc(mu(V,a[j]),-1),sc(mu(d[j],D),-1)) for j in ids[3:]]
    return [poly(x) for x in E+[N]],poly(C),poly(D),D,U,V

def primepart(f):
    return f.primitive()[1]
def strip(f,bs):
    f=primepart(f)
    for b in bs:
        if not b:continue
        while sum(f.degrees())>0:
            g=primepart(f.gcd(b))
            if sum(g.degrees())==0:break
            f=f.exquo(g)
        if sum(f.degrees())==0:break
    return f
@lru_cache(maxsize=None)
def few_Z(coeff,M,span):
    rr,Z=ring('Z',ZZ);f=rr.from_dict({(i,):a for i,a in enumerate(coeff) if a})
    if f==Z:return False
    n=f.degree();rev=rr.from_dict({(n-j,):c for (j,),c in f.items()})
    if f.gcd(rev).degree()==0:return False
    if any(not (Z**m-1).rem(f) for m in range(1,6*M+1)):return False
    if coeff==coeff[::-1] and n%2==0:
        x=Symbol('x');m=n//2;E=coeff[m]
        T,U=2,x
        if m>=1:E+=coeff[m+1]*U
        for j in range(2,m+1):
            T,U=U,(x*U-T).expand()
            E+=coeff[m+j]*U
        b=Rational(span.numerator,span.denominator)
        return bool(Poly(E,x).count_roots(2-Rational(10,9)/b**2,2))
    return True
def resZ(F):
    pols=[f.drop(w) for f in F if f.degree(w)<=0]
    if not pols:
        # All pair resultants are necessary (zero results carry no information).
        pols=[t for a,b in combinations(F,2) if (t:=a.resultant(b))]
    if not pols:return None
    Z=pols[0]
    for r in pols[1:]:Z=Z.gcd(r)
    return Z.primitive()[1]

@lru_cache(maxsize=None)
def fixed_factors(steps):
    factors=set()
    vals=[la(const(2),mon(a,b,-1),mon(-a,-b,-1)) for b,a in steps]
    for q in vals+[su(q,const(1)) for q in vals]+[su(a,b) for a,b in combinations(vals,2)]:
        f=poly(q)
        _,ff=f.factor_list()
        factors.update(g for g,j in ff)
    return sorted(factors,key=str)
def sf(f,ff):
    f=primepart(f)
    for b in ff:
        while sum(f.degrees())>=sum(b.degrees()):
            q,r=f.div(b)
            if r:break
            f=q
    return f
def assignment(n,contact):
    k=4 if contact else 5
    for ids in combinations(range(n),k):
        x=tuple(reversed(ids))
        yield (((-1,)+x) if contact else x)
    for ids in combinations(range(n),k-1):
        x=tuple(reversed(ids))
        for j in range(k):
            z0=x[:j]+(None,)+x[j:]
            yield (((-1,)+z0) if contact else z0)

def systems(FF,rads,bad,pos,curves,tot):
    if not FF:curves.append((pos,'no equations'));return
    if any(sum(f.degrees())==0 for f in FF):return
    G=FF[0]
    for f in FF[1:]:G=primepart(G.gcd(f))
    if sum(G.degrees())==0:
        yield FF
        return
    tot[pos[1],'common-bivar']+=1
    yield [f.exquo(G) for f in FF]
    if not rads:
        curves.append((pos,str(G)))
        return
    c,fac=G.factor_list()
    for g,m in fac:
        for q in rads:
            if not q:
                curves.append((pos,str(g),'radial identity'));continue
            assert q
            q=strip(q,bad)
            if q.rem(g)==0:
                curves.append((pos,str(g),'radial shared'));continue
            yield [g,q]

@lru_cache(maxsize=1)
def all_templates():
    return templates()

def run(regions=None):
    total=Counter();res=[];curves=[]
    for k,(d,U,steps,M,l,h) in enumerate(all_templates()):
        if regions is not None and k not in regions:continue
        S=U[-1]
        span=Q(S[0])+S[1]*l if S[1]>=0 else Q(S[0])+S[1]*h
        assert span>=M
        values=[la(const(2),mon(a,b,-1),mon(-a,-b,-1)) for b,a in steps]
        A=[(j,i) for i,j in U]
        bad=[poly(x) for x in values]+[poly(su(x,const(1))) for x in values]+[poly(su(a,b)) for a,b in combinations(values,2)]
        for contact in (True,False):
            if d==6:
                options=assignment(d,contact)
            else:
                pre=(-1,) if contact else ()
                options=(pre+tuple(reversed(v)) for v in combinations(range(d),4 if contact else 5))
            for ids in options:
                key='C' if contact else 'X'
                total[key,'raw']+=1
                vals=[None if j is None else const(1) if j==-1 else values[j] for j in ids]
                F,C,D,p,q,r=recon(A,vals)
                if not C:total[key,'radius1ident']+=1;continue
                FF=[strip(sf(f,fixed_factors(tuple(sorted(steps)))),[C,D]) for f in F if f]
                bad0=bad+[C,D]
                if any(sum(f.degrees())==0 for f in FF):total[key,'constant']+=1;continue
                rad=[]
                if d==7 or None in ids:
                    rad=[poly(su(mu(q,r),mu(v,mu(p,p)))) for v in values]
                if None in ids:
                    i=ids.index(None);w0,z0=A[i]
                    rad.append(poly(la(p,sc(sh(q,-w0,-z0),-1),sc(sh(r,w0,z0),-1))))
                for EE in systems(FF,rad,bad0,(k,key,ids),curves,total):
                    if any(sum(f.degrees())==0 for f in EE):continue
                    Z=resZ(EE)
                    if Z is None:total[key,'singular-resultants']+=1;curves.append((k,key,ids,'resZNone'));continue
                    c,fac=Z.factor_list()
                    for f,m in fac:
                        t=tuple(f.get((j,),0) for j in range(f.degree()+1))
                        if few_Z(t,M,span):
                            total[key,'factor']+=1;res.append((k,key,ids,t,EE,bad0,rad))
        if regions is not None:
            print('region',k,'cumulative counts',sorted(total.items()),flush=True)
    print('total',total,'curves',curves,'factors by degree',Counter(len(it[3])-1 for it in res),flush=True)
    return res,curves,total
@lru_cache(maxsize=None)
def field(coeffs):
    t=Dummy('formal_Z')
    f=Poly.from_list(coeffs,t,domain=QQ).monic()
    K=QQ.algebraic_field((f,t))
    assert K.mod.to_list()==f.rep.to_list()
    assert K.unit**f.degree()==-sum((K(c)*K.unit**j for j,c in enumerate(f.rep.to_list()[::-1][:-1])),K.zero)
    return K
def specialize(F,S,Rw):
    v={}
    for (i,j),c in F.items():
        v[i]=v.get(i,S.zero)+S(c)*S.unit**j
    return Rw.from_dict({(i,):c for i,c in v.items() if c})

def evstar(v,S):
    t=S.unit**-1
    r=S.zero
    for c in v.to_list():r=r*t+S(c)
    return r

from sympy.polys.galoistools import gf_gcd, gf_strip
PRIMES=(101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191)
@lru_cache(maxsize=None)
def finite_places(f):
    out=[]
    for p in PRIMES:
        cc=[c%p for c in f[::-1]]
        if not cc[0] or not cc[-1]:continue
        for a in range(1,p):
            b=0
            for c in cc:b=(b*a+c)%p
            if not b:
                out.append((p,a))
                if len(out)==3:return out
    return out
def mod_excluded(f,FF,rads):
    for p,a in finite_places(f):
        def reduce(F):
            v=[0]*(F.degree(w)+1) if F else []
            for (i,j),c in F.items():v[-1-i]=(v[-1-i]+c*pow(a,j,p))%p
            return v
        D=[reduce(F) for F in FF]
        if not any(d and d[0] for d in D):continue
        G=[]
        for d in D:
            G=gf_gcd(G,gf_strip(d),p,ZZ)
            if len(G)==1:return True
        if rads and all(len(gf_gcd(G,gf_strip(reduce(Q)),p,ZZ))==1 for Q in rads):
            return True
    return False

def normW(G,K):
    # Norm from Q[Z]/f to Q of the W polynomial.
    RW,W0,Z0=ring('Z0,W0',QQ)
    F=RW.from_dict({(i,j):c for (j,),a in G.items() for i,c in enumerate(a.to_list()[::-1])})
    C=RW.from_dict({(i,0):c for i,c in enumerate(K.mod.to_list()[::-1])})
    return F.resultant(C)
def clipW(G,K,f,M,lower,upper,S):
    a,b=S
    if a>0:span=Q(b) if upper is None else Q(a)/upper+b
    elif a<0:span=Q(a)/lower+b
    else:span=Q(b)
    assert span>=M
    P=normW(G,K)
    assert P
    for H,m in P.factor_list()[1]:
        den=lcm(*(int(c.denominator) for c in H.values()))
        t=tuple(int(den*H.get((j,),0)) for j in range(H.degree()+1))
        if few_Z(t,M,span):return False
    return True

def check_linear(G,k,ids,K):
    if G.degree()!=1 or None not in ids:return None
    d,U,steps,M,l,h=all_templates()[k]
    assert d==6
    z0=K.unit
    w0=-G.get((0,),K.zero)/G[(1,)]
    if not w0:return ('zero W',0)
    def val(p):
        return sum((K(c)*w0**i*z0**j for (i,j),c in p.items()),K.zero)
    A=[w0**j*z0**i for i,j in U]
    B=[a**-1 for a in A]
    Av=[(j,i) for i,j in U]
    Lv=[la(const(2),mon(j,i,-1),mon(-j,-i,-1)) for i,j in steps]
    dlist=[None if j is None else const(1) if j==-1 else Lv[j] for j in ids]
    _,_,_,DL,UL,VL=recon(Av,dlist)
    de=val(DL)
    if not de:return ('singular witness',0)
    p,q=val(UL)/de,val(VL)/de
    i=ids.index(None)
    lens=set(map(val,Lv))|{K.one,(p-A[i])*(q-B[i])}
    if K.zero in lens or len(lens)!=8:return ('degenerate palette',0)
    Ax=A+[K.zero,p];Bx=B+[K.zero,q]
    if not all((p-a)*(q-b) in lens for a,b in zip(Ax[:-1],Bx[:-1])):return ('bad witness incidences',0)
    p1,q1=B[1]-B[0],A[1]-A[0]
    p2,q2=B[2]-B[0],A[2]-A[0]
    de2=p1*q2-q1*p2
    if not de2:return ('singular anchor triple',0)
    inve=de2**-1
    points=set()
    for i in lens:
        for j in lens:
            for k0 in lens:
                a,b=i-j,i-k0
                u=(a*q2-q1*b)*inve
                v=(p1*b-a*p2)*inve
                if all((u-a0)*(v-b0) in lens for a0,b0 in zip(Ax,Bx)):
                    points.add((u,v))
    return ('complete eight-length support',len(points))

def specialize_all(res,curves):
    H=Counter();out=[]
    for k,key,ids,f,FF,bad,rads in res:
        if all_templates()[k][0]==6 and mod_excluded(f,FF,rads):H[key,'local modulus']+=1;continue
        S=field(f[::-1]);RW,W=ring('W',S)
        D=[specialize(F,S,RW) for F in FF]
        if all(not d for d in D):
            H[key,'allzero']+=1;out.append((k,key,ids,f,'allzero'));continue
        G=RW.zero
        for d in D:
            if d:G=G.gcd(d)
        if G.degree()<=0:H[key,'const']+=1;continue
        for b in bad:
            B=specialize(b,S,RW)
            if not B:G=RW.one;break
            while G.degree()>0:
                d=G.gcd(B)
                if d.degree()<=0:break
                G=G.exquo(d)
            if G.degree()<=0:break
        if G.degree()<=0:H[key,'bad']+=1;continue
        # Restrict to a known radial value.
        L=RW.one
        for Q in rads:
            q=specialize(Q,S,RW)
            if not q:L=RW.zero;break
            L=(L*q).rem(G)
            if not L:break
        if rads:G=G.gcd(L)
        if G.degree()<=0:H[key,'radial']+=1;continue
        # conjugation sends Z and W to their inverses at an actual phase.
        t=G.degree(); rev=RW.from_dict({(t-i,):evstar(u,S) for (i,),u in G.items()})
        G=G.gcd(rev)
        if G.degree()<=0:H[key,'nonunit']+=1;continue
        # Both free variables are gaps; the primitive W phase also lies below pi/(3*M).
        M=all_templates()[k][3]
        for m in range(1,6*M+1):
            badm=W**m-1
            while G.degree()>0:
                q=G.gcd(badm)
                if q.degree()<=0:break
                G=G.exquo(q)
            if G.degree()<=0:break
        if G.degree()<=0:H[key,'W-small-order']+=1;continue
        _,U,steps,M,l,h=all_templates()[k]
        if clipW(G,S,f,M,l,h,U[-1]):H[key,'W-arc']+=1;continue
        m=check_linear(G,k,ids,S)
        if m is not None:
            reason,count=m
            print('linear complete palette extension',k,key,ids,reason,'extra',count,flush=True)
            if count<10:H[key,'extension']+=1;continue
        H[key,'remain']+=1
        out.append((k,key,ids,f,str(G)))
    print('specialize summary',H,'unresolved',out,'curves',curves,flush=True)
    return H,out

def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('--differences',type=int,choices=[6,7])
    parser.add_argument('--regions',nargs='+',type=int)
    args=parser.parse_args()
    count=Counter(r[0] for r in all_templates())
    assert count=={6:15,7:42}
    regions=list(range(57)) if args.regions is None else args.regions
    assert len(regions)==len(set(regions)) and all(0<=k<57 for k in regions)
    if args.differences is not None:
        assert args.regions is None
        regions=[i for i in regions if all_templates()[i][0]==args.differences]
    print('checked regions',regions,flush=True)
    res,curves,total=run(set(regions))
    for key,by_count in [('C',{6:95,7:35}),('X',{6:81,7:21})]:
        assert total[key,'raw']==sum(by_count[all_templates()[i][0]] for i in regions)
    H,out=specialize_all(res,curves)
    assert not out and not curves
    assert len(res)==sum(H.values())

if __name__=='__main__':main()

