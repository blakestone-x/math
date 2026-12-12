from itertools import product,permutations
from collections import Counter
import sympy as sp
u,v=sp.symbols('u v')
m=7
def canon(w):
    return min(r[k:]+r[:k] for p in permutations('ABC') if all(w.count(a)==w.count(b) for a,b in zip('ABC',p)) for z in [''.join(dict(zip('ABC',p))[k] for k in w)] for r in (z,z[::-1]) for k in range(m))
def closure(w):
    a,b,c=map(w.count,'ABC')
    d={'A':(1,0,1),'B':(0,1,1),'C':(-a,-b,1)} if c==1 else {'A':(2,0,1),'B':(0,1,1),'C':(-3,-1,-1)}
    x=y=0; sgn=1; rows=[(x,y,sgn)]
    for s in w[:-1]:
        q,r,e=d[s]; x+=q;y+=r;sgn*=e;rows.append((x,y,sgn))
    def pp(f):
        xx=min(f*x for x,y,s in rows); yy=min(f*y for x,y,s in rows)
        return sp.Poly(sum(s*u**(f*x-xx)*v**(f*y-yy) for x,y,s in rows),u,v)
    return pp(1),pp(-1)
ws={canon(''.join(w)) for w in product('ABC',repeat=m) if set(w)==set('ABC') and w.count('A')>=w.count('B')>=w.count('C')}

from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from itertools import combinations,product
U,uu=ring('u',QQ)
K=U.to_field()
V,vv=ring('v',K)
def project(p):
    return V.from_dict({(j,):K(U.from_dict({(i,):QQ.convert(c) for (i,q),c in p.terms() if q==j})) for j in range(p.degree(v)+1)})
assert project(sp.Poly(3*u*v+u*u*v+v+u,u,v))==V(K(uu))+vv*(3*V(K(uu))+V(K(uu**2))+1)
class Q:
    __slots__=('p',)
    kernel=None
    def __init__(self,p):self.p=(p.p if isinstance(p,Q) else V(p)).rem(Q.kernel)
    def __add__(self,o):return Q(self.p+Q(o).p)
    __radd__=__add__
    def __neg__(self):return Q(-self.p)
    def __sub__(self,o):return self+-Q(o)
    def __rsub__(self,o):return Q(o)+-self
    def __mul__(self,o):return Q(self.p*Q(o).p)
    __rmul__=__mul__
    def __pow__(self,k):
        if k<0:
            a,b,g=self.p.gcdex(Q.kernel)
            assert g==V.one and (a*self.p+b*Q.kernel)==g
            return Q(a)**(-k)
        a=Q(1)
        for _ in range(k):a=a*self
        return a
    def __eq__(self,o):return self.p==Q(o).p
    def __hash__(self):return hash(self.p)
    def __bool__(self):return bool(self.p)
def add(A,B):return A[0]+B[0],A[1]+B[1]
def sub(A,B):return A[0]-B[0],A[1]-B[1]
def pp(A,B):return A[0]*B[0],A[1]*B[1]
def norm(A):return A[0]*A[1]
def mul(A,v):return A[0]*v,A[1]*v
def ns(A,B):return norm(sub(A,B))

from functools import lru_cache
from fractions import Fraction
@lru_cache(None)
def nm(f,H):
    if not f:return U.zero
    a=f.get((0,),K.zero);b=f.get((1,),K.zero)
    assert f.degree()<=1 and H.degree()==2
    n=H[(2,)]*a*a-H[(1,)]*a*b+H[(0,)]*b*b
    assert n
    p=n.numer
    if not p.degree():return U.one
    q=U.from_dict({(p.degree()-i[0],):v0 for i,v0 in p.items()})
    g=p.gcd(q).sqf_part()
    return g.monic()
def lcm(a,b):return (a*b).exquo(a.gcd(b)).monic()
def phase(w,p):
    return [x for q,_ in p.factor_list()[1] for x in phase_factor(w,q)]
def phase_factor(w,p):
    if p.degree()<=0:return []
    s=sp.symbols('s',real=True)
    e=sp.I if w.count('C')==2 else -1
    R,ss=ring('s',QQ.algebraic_field(sp.I))
    ki=R.domain.from_sympy(sp.I);rs=R.one+ki*ss;rz=(ki if e==sp.I else -1)*(R.one-ki*ss)
    pp=sum(c*rz**i[0]*rs**(p.degree()-i[0]) for i,c in p.items())
    H=sp.Poly(pp.as_expr().subs(sp.Symbol('s'),s),s,extension=sp.I)
    F,G=[sp.Poly(a,s,domain=sp.QQ) for a in sp.expand(H.as_expr()).as_real_imag()]
    W=F.gcd(G)
    lim=sp.Rational(268,1000) if w.count('C')==2 else sp.Rational(58,100)
    out=[]
    for h,n in W.factor_list()[1]:
        I=h.intervals(eps=sp.Rational(1,10**48),inf=0,sup=lim)
        out.extend((h.monic(),a,b) for (a,b),n in I)
    return out
def centerrows(w):
    F,G=closure(w);H=F.gcd(G);Q.kernel=project(H)
    assert Q.kernel.degree()==2
    u0,v0=Q(V(K(uu))),Q(vv)
    a,b,c=map(w.count,'ABC')
    if c==1:
        ac={'A':u0,'B':v0,'C':u0**(-a)*v0**(-b)}
    else:
        ac={'A':u0**2,'B':v0,'C':-u0**(-3)*v0**(-1)}
    dc={k:(z,z**(-1)) for k,z in ac.items()}
    A0=[(Q(0),Q(0)),(Q(1),Q(1))]
    d=(Q(1),Q(1))
    for h in w[:5]:
        d=pp(d,dc[h]);A0.append(add(A0[-1],d))
    d=pp(d,dc[w[5]])
    assert add(A0[-1],d)==(Q(0),Q(0))
    L=list(dict.fromkeys(ns(P,Q0) for P,Q0 in combinations(A0,2)))
    print(w,'palette',len(L),flush=True)
    assert len(L)==7
    norms=set(nm(z.p,Q.kernel) for z in L)
    norms.update(nm((a-b).p,Q.kernel) for a,b in combinations(L,2))
    colls={x for n in norms for x in phase(w,n)}
    print('collision phases',len(colls),flush=True)

    hits=U.one;counter=Counter()
    for a0,b0,c0 in combinations(A0,3):
        V1,W1=sub(b0,a0),sub(c0,a0)
        E=V1[1]*W1[0]-V1[0]*W1[1]
        assert E
        b=norm(b0)-norm(a0);c=norm(c0)-norm(a0)
        X=(b*W1[0]-c*V1[0],V1[1]*c-W1[1]*b)
        if any(X==mul(A,E) for A in A0):
            counter['reference']+=1
            continue
        R2=ns(X,mul(a0,E))
        E2=E**2
        scaled=[E2*l for l in L]
        g=U.zero
        for p,Z0 in enumerate(A0):
            if Z0 in (a0,b0,c0):continue
            r=ns(X,mul(Z0,E))
            pieces=[r-R2]+[r-z for z in scaled]
            if any(not rr for rr in pieces):
                continue
            new=U.one
            for rr in pieces:
                y=nm(rr.p,Q.kernel)
                if g:y=y.gcd(g)
                new=lcm(new,y)
                if new==g:break
            g=new
            if g==U.one:break
        if g:
            hits=lcm(hits,g);counter['constrained center']+=1
        else:
            raise AssertionError((a0,b0,c0))
    ex=set(phase(w,hits))
    print('center phase rows',hits.degree(),len(ex),sorted(counter.items()),flush=True)
    return colls,ex
from fractions import Fraction
from math import isqrt
from itertools import combinations, combinations_with_replacement, product

IIQ=1<<180
def ceil(a,b): return -((-a)//b)
class I:
    __slots__=('lo','hi')
    @staticmethod
    def rat(x):
        x=Fraction(int(x.numerator),int(x.denominator))
        return I(x.numerator*IIQ//x.denominator,ceil(x.numerator*IIQ,x.denominator))
    def __init__(self,a,b=None):
        self.lo=a; self.hi=a if b is None else b
        assert self.lo<=self.hi
    def __add__(self,o): return I(self.lo+o.lo,self.hi+o.hi)
    def __neg__(self): return I(-self.hi,-self.lo)
    def __sub__(self,o): return self+-o
    def __mul__(self,o):
        v=[self.lo*o.lo,self.lo*o.hi,self.hi*o.lo,self.hi*o.hi]
        return I(min(v)//IIQ,ceil(max(v),IIQ))
    def __truediv__(self,o):
        assert not o.zero()
        if o.hi<0:return (-self)/(-o)
        return I(min(a*IIQ//b for a in (self.lo,self.hi) for b in (o.lo,o.hi)),
                 max(ceil(a*IIQ,b) for a in (self.lo,self.hi) for b in (o.lo,o.hi)))
    def sq(self):
        tmp=[self.lo*self.lo,self.hi*self.hi]
        return I(0 if self.zero() else min(tmp)//IIQ,ceil(max(tmp),IIQ))
    def sqrt(self):
        assert self.hi>=0
        a=isqrt(max(0,self.lo)*IIQ)
        n=self.hi*IIQ
        b=isqrt(n)
        return I(a,b+int(b*b<n))
    def ov(self,o):return self.lo<=o.hi and o.lo<=self.hi
    def zero(self):return self.lo<=0<=self.hi
    def join(self,o):return I(min(self.lo,o.lo),max(self.hi,o.hi))
    def __repr__(self):return str((self.lo,self.hi))

Z=I(0); ONE=I(IIQ); HALF=I(IIQ//2); TWO=I(2*IIQ); FOUR=I(4*IIQ)
def ia(a,b): return (a[0]+b[0],a[1]+b[1])
def isu(a,b): return (a[0]-b[0],a[1]-b[1])
def imul(c,v): return (c*v[0],c*v[1])
def dot(a,b): return a[0]*b[0]+a[1]*b[1]
def cross(a,b): return a[0]*b[1]-a[1]*b[0]
def turn(a): return -a[1],a[0]
def sqnorm(a):return a[0].sq()+a[1].sq()
def norms(a):return dot(a,a)
def dists(a,b):return sqnorm(isu(a,b))
def in_box(a,b):return a[0].ov(b[0]) and a[1].ov(b[1])




def ei(f,T):
    y=Z
    for a in f.all_coeffs():y=y*T+I.rat(a)
    return y
def rn(a,b):return I(I.rat(a).lo,I.rat(b).hi)
def cc_mul(p,q):return p[0]*q[0]-p[1]*q[1],p[0]*q[1]+p[1]*q[0]
def cc_pow(p,j):
    if j<0:return cc_pow((p[0],-p[1]),-j)
    d=(ONE,Z)
    for _ in range(j):d=cc_mul(d,p)
    return d
def rotor(t,half):
    c=(ONE-t.sq())/(ONE+t.sq()); s=TWO*t/(ONE+t.sq())
    return (s,c) if half else (-c,s)
def t_model(w,s,y):
    F,G=closure(w);H=F.gcd(G)
    uc=sp.I if w.count('C')==2 else -1
    n=H.degree(u)
    h=sum(c*(uc*(1-sp.I*s))**i*(1+sp.I*s)**(n-i)*(-1+sp.I*y)**j*(1+sp.I*y)**(2-j) for (i,j),c in H.terms())
    A,B=sp.expand(h).as_real_imag()
    assert (A==0)!=(B==0)
    return sp.Poly(A or B,y)

def siv(v0,T):
    z=Z
    for c in v0.to_list():
        z=z*T+I.rat(c)
    return z
def actual_model(h,T,Y,equation):
    s=h.gen
    D0=QQ.algebraic_field((h,s));R0,y0=ring('y0',D0)
    sm=R0.ground_new(D0.unit)
    g0=R0.from_dict({(i[0],):D0([QQ.convert(c) for c in sp.Poly(k,s,domain=sp.QQ).all_coeffs()]) for i,k in equation.terms()})
    assert g0.degree() in (1,2)
    for g,d in g0.factor_list()[1]:
        out=Z
        for i in range(g.degree(),-1,-1):
            out=out*Y+siv(g.get((i,),D0.zero),T)
        if out.zero():
            yield R0,sm,y0,g

def vf(R0,g,sm,y0):
    class A:
        __slots__=('p',)
        def __init__(self,p):self.p=(p.p if isinstance(p,A) else R0(p)).rem(g)
        def __add__(self,b):return A(self.p+A(b).p)
        __radd__=__add__
        def __neg__(self):return A(-self.p)
        def __sub__(self,b):return self+-A(b)
        def __rsub__(self,b):return A(b)+-self
        def __mul__(self,b):return A(self.p*A(b).p)
        __rmul__=__mul__
        def __pow__(self,j):
            if j<0:
                r,s,t=self.p.gcdex(g);assert t==R0.one
                return A(r)**(-j)
            o=A(1)
            for _ in range(j):o=o*self
            return o
        def __truediv__(self,b):return self*A(b)**-1
        def __eq__(self,b):return self.p==A(b).p
        def __hash__(self):return hash(self.p)
    return A,A(sm),A(y0)

def fmul(z,w):return z[0]*w[0]-z[1]*w[1],z[0]*w[1]+z[1]*w[0]
def fpowp(z,j,one):
    if j<0:return fpowp((z[0],-z[1]),-j,one)
    w=(one,one-one)
    for _ in range(j):w=fmul(w,z)
    return w
def frot(t,half,one):
    c=(one-t*t)/(one+t*t);s=2*t/(one+t*t)
    return (s,c) if half else (-c,s)
def fnorm(A):return A[0]*A[0]+A[1]*A[1]
def fd(A,B):return fnorm(sub(A,B))
def fdet(A,B):return A[0]*B[1]-A[1]*B[0]
def exactrefs(w,A,x,y):
    half=w.count('C')==2
    a,b,c=map(w.count,'ABC')
    one=A(1);zero=A(0)
    U,V=frot(x,half,one),frot(y,False,one)
    W=fmul(fpowp(U,-3 if half else -a,one),fpowp(V,-1 if half else -b,one))
    if half: W=(-W[0],-W[1]);U=fpowp(U,2,one)
    z={'A':U,'B':V,'C':W}
    X=[(zero,zero),(one,zero)];d=(one,zero)
    for ch in w[:5]:
        d=fmul(d,z[ch]);X.append(add(X[-1],d))
    assert add(X[-1],fmul(d,z[w[5]]))==(zero,zero)
    return X,z
def capphase(w,anchors,h,T,Y,f,bound,ties):
    for R0,sm,y0,g in actual_model(h,T,Y,f):
        A,x,y=vf(R0,g,sm,y0)
        XX,steps=exactrefs(w,A,x,y)
        if bound and any(z[1]==0 or 2*z[0]==-1 for z in steps.values()):
            yield ('exact boundary',);continue
        if ties and len({z[0] for z in steps.values()})<3:
            yield ('equal deficit',);continue
        vert=[(i,j) for i in range(7) for j in range(i+1,7)]
        P={}
        for i,j in vert:
            z=fd(XX[i],XX[j]);P.setdefault(z,dists(anchors[i],anchors[j]))
        n=len(P)
        if n<6:
            yield ('small palette',n);continue
        L,LI=tuple(P),tuple(P.values())
        k=8-n
        seen=set()
        for tr in (combinations(range(7),3) if k else ((0,1,2),)):
            a,b,c=tr
            X0,Y0,Z0=[anchors[i] for i in tr]
            V0,W0=isu(Y0,X0),isu(Z0,X0)
            D=cross(V0,W0)
            assert not D.zero()
            m0=sqnorm(X0)-sqnorm(Y0);m1=sqnorm(X0)-sqnorm(Z0)
            xa,xb,xc=[XX[i] for i in tr]
            V1,W1=sub(xb,xa),sub(xc,xa)
            E0=fdet(V1,W1)
            IE=None
            n0=fnorm(xa)-fnorm(xb);n1=fnorm(xa)-fnorm(xc)
            def cand(a,b,V,W,E):return ((a*W[1]-b*V[1])/E,(V[0]*b-W[0]*a)/E)
            def cand1(a,b):
                nonlocal IE
                if IE is None:IE=E0**-1
                return ((a*W1[1]-b*V1[1])*IE,(V1[0]*b-W1[0]*a)*IE)
            rev={l:i for i,l in enumerate(L)}
            forbidden={tuple(rev.get(fd(x,XX[j]),-1) for j in tr) for x in XX}
            half=A(1)/2
            def excess(Q0):
                ds=[dists(Q0,R) for R in anchors]
                if any(z.lo>IIQ for z in ds):return True
                bnds=sorted((z for z in ds if all(not z.ov(m) for m in LI)),key=lambda z:z.hi)
                last=None;n0=0
                for r0 in bnds:
                    if last is None or r0.lo>last:
                        n0+=1;last=r0.hi
                return n0>k
            def attempt(Q0,Q1):
                if Q1 in XX:return
                if any(dists(Q0,R).lo>IIQ for R in anchors):return
                nv={fd(Q1,x) for x in XX}-set(L)
                if len(nv)<=k:seen.add(Q1)
            if k:
                c0=cand(-HALF*m0,-HALF*m1,V0,W0,D)
                if not excess(c0):attempt(c0,cand1(-n0*half,-n1*half))
            for i,j,r in product(range(n),repeat=3):
                if (i,j,r) in forbidden:continue
                q0=cand(HALF*(LI[i]-LI[j]-m0),HALF*(LI[i]-LI[r]-m1),V0,W0,D)
                if not dists(q0,X0).ov(LI[i]) or excess(q0):continue
                q1=cand1((L[i]-L[j]-n0)*half,(L[i]-L[r]-n1)*half)
                if fd(q1,xa)!=L[i]:continue
                attempt(q0,q1)
        yield ('cap',n,len(seen))

def physical_rows(w,allrows):
    s=sp.Symbol('s',real=True);y=sp.Symbol('y',real=True)
    half=w.count('C')==2
    f=t_model(w,s,y)
    coeff=[sp.Poly(x,s,domain=sp.QQ) for x in f.all_coeffs()]
    cts=Counter(); maxima=Counter()
    R=z0=None
    for (h,lo,hi),flg in sorted(allrows.items(),key=lambda row:row[0][1]):
        B0=sp.Poly(s*s-4*s+1 if half else 3*s*s-1,s,domain=sp.QQ).monic()
        if h==B0 or h==sp.Poly(s,s,domain=sp.QQ):
            cts['A boundary']+=1
            continue
        T=rn(lo,hi)
        fq=[Z if p.rem(h).is_zero else ei(p,T) for p in coeff]
        a,b,c=fq
        if a.zero():
            assert a.lo==a.hi==0 and not b.zero()
            Y=[-c/b]
        else:
            disc=b.sq()-FOUR*a*c
            disc0=coeff[1]**2-4*coeff[0]*coeff[2]
            if disc0.rem(h).is_zero:disc=Z
            if disc.hi<0:
                cts['complex B']+=1;continue
            offsets=(Z,) if disc.hi==0 else (disc.sqrt(),-disc.sqrt())
            Y=[(-b+shift)/(TWO*a) for shift in offsets]
        for k,Y0 in enumerate(Y):
            a,b,c=map(w.count,'ABC')
            U,V=rotor(T,half),rotor(Y0,False)
            W=cc_mul(cc_pow(U,-3 if half else -a),cc_pow(V,-1 if half else -b))
            if half:W=(-W[0],-W[1]);U=cc_pow(U,2)
            if any(X[1].hi<0 or X[0].lo>-HALF.lo for X in (U,V,W)):
                cts['out of sector']+=1;continue
            boundary=any(X[1].zero() or (X[0]+HALF).zero() for X in (U,V,W))
            tied=tuple((i,j) for i,j in combinations(range(3),2) if (U,V,W)[i][0].ov((U,V,W)[j][0]))
            z={'A':U,'B':V,'C':W}
            anchors=[(Z,Z),(ONE,Z)]
            d=(ONE,Z)
            for ch in w[:5]:
                d=cc_mul(d,z[ch]);anchors.append(ia(anchors[-1],d))
            ds0=[dists(A,B0) for A,B0 in combinations(anchors,2)]
            dsl=[]
            for z in sorted(ds0,key=lambda z:z.lo):
                if dsl and dsl[-1].ov(z):dsl[-1]=dsl[-1].join(z)
                else:dsl.append(z)
            if len(dsl)>8 or any(z.lo>IIQ for z in ds0):
                cts['too large']+=1;continue
            caps=list(capphase(w,anchors,h,T,Y0,f,boundary,tied))
            assert caps and all(z[0] in ('cap','equal deficit','exact boundary') for z in caps)
            for z in caps:
                if z[0]=='cap':
                    assert z[1] in (6,7) and z[2]<={'AAAABCB':7,'AABACAB':4,'ABABACC':5}[w]
                    maxima[(z[1],z[2])]+=1
            print('support',w,float((lo+hi)/2),k,flg,'palette',len(dsl),'results',caps,flush=True)
    print('physical exclusions',sorted(cts.items()),flush=True)
    print('fixed caps summary',w,sorted(maxima.items()),flush=True)



def intersection(f,g):
    if not f:return g
    if not g:return f
    return f.gcd(g)
def union(f,g):
    if not f or not g:return U.zero
    return lcm(f,g)
def hitproduct(f,g):
    if f==U.one:return f
    if any(not x for x in g):return f
    w=U.one
    for x in g:
        y=intersection(f,nm(x.p,Q.kernel))
        w=union(w,y)
        if w==f:break
    return w
def knownrows(w):
    F,G=closure(w);H=F.gcd(G);Q.kernel=project(H)
    assert Q.kernel.degree()==2
    u0,v0=Q(V(K(uu))),Q(vv)
    a,b,c=map(w.count,'ABC')
    if c==1:
        ac={'A':u0,'B':v0,'C':u0**(-a)*v0**(-b)}
    else:
        ac={'A':u0**2,'B':v0,'C':-u0**(-3)*v0**(-1)}
    dc={k:(z,z**(-1)) for k,z in ac.items()}
    A0=[(Q(0),Q(0)),(Q(1),Q(1))]
    d=(Q(1),Q(1))
    for h in w[:5]:
        d=pp(d,dc[h]);A0.append(add(A0[-1],d))
    d=pp(d,dc[w[5]])
    assert add(A0[-1],d)==(Q(0),Q(0))
    L=list(dict.fromkeys(ns(P,Q0) for P,Q0 in combinations(A0,2)))
    assert len(L)==7 and L[0]==1
    L=L[1:]
    hits=U.one; counts=Counter()
    TR=((0,1,2),(0,1,3),(0,2,3),(1,2,3),(4,5,6))
    assert all(any(set(t)<=set(q) for t in TR) for q in combinations(range(7),5))
    for tr in TR:
        P0,P1,P2=[A0[i] for i in tr]
        others=[A0[i] for i in range(7) if i not in tr]
        V1,W1=sub(P1,P0),sub(P2,P0)
        E=V1[1]*W1[0]-V1[0]*W1[1]
        assert E
        n01=norm(P0)-norm(P1);n02=norm(P0)-norm(P2)
        E2=E**2
        origin=mul(P0,E)
        cross_v=[sub(Z0,P0) for Z0 in others]
        cross_n=[norm(Z0)-norm(P0) for Z0 in others]
        El=[E*l for l in L]
        for i,j,k in product(range(6),repeat=3):
            b=L[i]-L[j]-n01;c=L[i]-L[k]-n02
            X=(b*W1[0]-c*V1[0],V1[1]*c-W1[1]*b)
            if any(X==mul(A,E) for A in A0):
                counts['reference']+=1
                continue
            f=ns(X,origin)-E2*L[i]
            g=nm(f.p,Q.kernel)
            if g==U.one:
                counts['first norm excludes']+=1
                continue
            r=[X[0]*d[1]+X[1]*d[0]-E*(L[i]+n0) for d,n0 in zip(cross_v,cross_n)]
            hit=[hitproduct(g,[x+l for l in El]) for x in r]
            g0=U.one
            for a,b in combinations(range(4),2):
                t1=intersection(hit[a],hit[b])
                if t1==U.one:continue
                c,d=[h for h in range(4) if h not in (a,b)]
                f2=intersection(t1,union(hit[c],hit[d]))
                if f2!=t1:
                    f2=union(f2,hitproduct(t1,[r[c]-r[d]]))
                g0=union(g0,f2)
            assert g0
            if g0==U.one:counts['remaining anchor constraints exclude']+=1
            else:counts['projected assignment']+=1
            hits=lcm(hits,g0)
        print('triple',w,tr,sorted(counts.items()),'product degree',hits.degree(),flush=True)
    ex=set(phase(w,hits))
    print('noncontact normal phases',w,hits.degree(),len(ex),flush=True)
    return ex

import sys
for w in sys.argv[1:] or ('AAAABCB','AABACAB','ABABACC'):
    co,ex=centerrows(w)
    g=knownrows(w)
    physical_rows(w,{z:(z in co,z in ex,z in g) for z in co|ex|g})
