#!/usr/bin/env python3
"""Finite extension locus on all reflected C7 collision curves."""
import sympy as sp
from itertools import combinations,product
from collections import Counter
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
def tangents(f,u,v):
    x,y=sp.symbols('x y',real=True)
    P=sp.Poly(f,u,v)
    I=sp.I
    h=sum(c*(-1+I*x)**i*(1+I*x)**(4-i)*(-1+I*y)**j*(1+I*y)**(4-j) for (i,j),c in P.terms())
    N,M=sp.expand(h).as_real_imag()
    assert M==0 and sp.expand(N-N.xreplace({x:y,y:x}))==0
    p=sp.Poly(N,y)
    A=[(x*x+1)*(1-3*x*x),(x*x-1)*(3*x*x-1),
       (3-x*x)*(17*x**4-6*x*x+1)/3,
       -35*x**6+51*x**4-9*x*x+1,
       (x**4-12*x**3+2*x*x+4*x+1)*(x**4+12*x**3+2*x*x-4*x+1)]
    B=[A[0],(1-3*x*x)*(x**3+3*x*x-x+1)/(x+1),
       -2*(x*x+1)*(13*x**4+10*x**3-12*x*x+2*x-1)/(3*(x+1)**2),
       -4*x*(x*x+1)**2*(5*x*x-2*x-1)/(x+1)**3,
       -4*(x*x+1)**3*(9*x*x-8*x+1)/(x+1)**4]
    for cap,coeff in ((x,A),((1-x)/(1+x),B)):
        for i,expected in enumerate(coeff):
            b=sum(p.nth(j)*cap**j*sp.binomial(i,j)/sp.binomial(4,j) for j in range(i+1))
            assert sp.cancel(b-expected)==0
    print('tangent polynomial symmetry and all 10 exact Bernstein coefficients verified',flush=True)

def modscreen(factor,alpha,beta,pool=(1009,1021,1031)):
    for p in pool:
        assert sp.isprime(p)
        hterms=[(i,j,int(c.numerator)*pow(int(c.denominator),-1,p)%p) for (i,j),c in factor.items()]
        def valq(nd,U,V):
            def ev(q):return sum(int(c.numerator)*pow(int(c.denominator),-1,p)*pow(U,i,p)*pow(V,j,p) for (i,j),c in q.items())%p
            a,b=ev(nd.numer),ev(nd.denom)
            if not b:return None
            return a*pow(b,-1,p)%p
        hist=Counter()
        for U in range(2,min(p,200)):
            z0=[0]*9
            for i,j,c in hterms:z0[j]=(z0[j]+c*pow(U,i,p))%p
            for V in range(2,p):
                if sum(c*pow(V,j,p) for j,c in enumerate(z0) if c)%p:continue
                pp=valq(alpha,U,V)
                qq=valq(beta,U,V)
                if pp is None or not qq:hist['pole']+=1;continue
                M=(-pp*pow(qq,-1,p))%p
                if not M:hist['zero step']+=1;continue
                W=M*pow(U*V%p,-1,p)%p
                DD=pow(M,-2,p)
                if len({U,V,W,DD})!=4 or p-1 in (U,V,W,DD):
                    hist['angle equality']+=1;continue
                d=1;X=[(0,0)]
                for turn in ('',)+tuple('ABCCB'):
                    if turn:d=d*{'A':U,'B':V,'C':W}[turn]%p
                    x,y=X[-1];X.append(((x+d)%p,(y+pow(d,-1,p))%p))
                if (X[-1][0]+d*U)%p or (X[-1][1]+pow(d*U%p,-1,p))%p:
                    raise AssertionError((p,U,V,M,W))
                def sq(A,B):return (A[0]-B[0])*(A[1]-B[1])%p
                L=list(dict.fromkeys(sq(A,B) for A,B in combinations(X,2)))
                assert len(L)<=8
                if 0 in L or len(L)!=8:
                    hist['short palette']+=1;continue
                O,A,B=X[:3]
                v1=(A[0]-O[0],A[1]-O[1]);v2=(B[0]-O[0],B[1]-O[1])
                d=(v1[1]*v2[0]-v1[0]*v2[1])%p
                if not d:hist['collinear']+=1;continue
                I=pow(d,-1,p)
                refs={tuple(sq(Y,Q) for Q in X[:3]) for Y in X}
                extras=[]
                for i,j,k in product(L,repeat=3):
                    if (i,j,k) in refs:continue
                    a,b=(i-j-sq(O,(0,0))+sq(A,(0,0)))%p,(i-k-sq(O,(0,0))+sq(B,(0,0)))%p
                    Z=((a*v2[0]-b*v1[0])*I%p,(v1[1]*b-v2[1]*a)*I%p)
                    if sq(Z,O)!=i:continue
                    if all(sq(Z,Z0) in L for Z0 in X):
                        extras.append(Z)
                if extras:
                    hist['mod extra']+=1;continue
                return p,U,V,M,len(refs),dict(hist)
        print('failed sample',p,dict(hist),flush=True)
    return None

def palindromic():
    UV,u00,v00=ring('u,v',QQ)
    K=UV.to_field();R,p=ring('p',K)
    u=R(K(u00));v=R(K(v00))
    S=1+u+u*v
    # Laurent monomials are made in the coefficient field, not as ring negative powers.
    ui=R(K(u00)**-1);vi=R(K(v00)**-1)
    B=1+ui+ui*vi
    H=B*p*p+p+S
    class Q:
        __slots__=('p',)
        def __init__(self,p):self.p=(p.p if isinstance(p,Q) else R(p)).rem(H)
        def __add__(self,b):return Q(self.p+Q(b).p)
        __radd__=__add__
        def __neg__(self):return Q(-self.p)
        def __sub__(self,b):return self+-Q(b)
        def __rsub__(self,b):return Q(b)+-self
        def __mul__(self,b):return Q(self.p*Q(b).p)
        __rmul__=__mul__
        def __pow__(self,k):
            if k<0:
                a,b,g=self.p.gcdex(H)
                assert g==R.one
                return Q(a)**(-k)
            o=Q(1)
            for _ in range(k):o=o*self
            return o
        def __eq__(self,b):return self.p==Q(b).p
        def __hash__(self):return hash(self.p)
    Z=Q(p)*Q(ui)*Q(vi)
    E=[Q(1)]
    for t in 'ABCCBA':
        E.append(E[-1]*{'A':Q(u),'B':Q(v),'C':Z}[t])
    assert sum(E)==0
    F=[(Q(0),Q(0))]
    for t in E[:-1]:
        a,b=F[-1]
        F.append((a+t,b+t**-1))
    Lab=list(dict.fromkeys((p[0]-q[0])*(p[1]-q[1]) for p,q in combinations(F,2)))
    assert len(Lab)==9
    print('palindromic formal labels',len(Lab))

    def label(i,j):
        a,b=F[i],F[j%7]
        return (a[0]-b[0])*(a[1]-b[1])
    word='ABCCBAD'
    short={word[i]:label(i,i+2) for i in range(7)}
    long={''.join(sorted(word[i]+word[(i+1)%7])):label(i,i+3) for i in range(7)}
    assert set(short)==set('ABCD')
    assert set(long)=={'AB','AD','BC','CC'}
    assert len(set(short.values())|set(long.values())|{Q(1)})==9
    def norm0(f):
        t=f.p
        a=t.get((0,),K.zero);b=t.get((1,),K.zero)
        n=H[(2,)]*a*a-a*b+H[(0,)]*b*b
        assert n
        return n.numer.monic()
    pairs=[(i,j,a-b) for i,a in sorted(short.items()) for j,b in sorted(long.items())]
    pairs += [(i,j,long[i]-long[j]) for i,j in combinations(sorted(long),2) if set(i).isdisjoint(j)]
    assert len(pairs)==19
    removed={('A','AB'),('A','BC'),('A','CC'),('B','AD'),('B','BC'),('C','AB'),('C','AD'),('D','BC')}
    retained=set();factors=set();focus=None;proofs={}
    for i,j,g in pairs:
        p0=norm0(g)
        f0=[q.monic() for q,_ in p0.factor_list()[1]]
        factors.update(f0)
        if (i,j)==('A','BC'):focus=f0
        if (i,j) not in removed:
            retained.update(f0)
            for f in f0:
                assert f not in proofs
                proofs[f]=(i,j,g.p.get((0,),K.zero),g.p.get((1,),K.zero))
    su,sv=UV.symbols
    def P(a):return UV.from_expr(a).monic()
    i0=P(su**2-su*sv+sv**2)
    i1=P(su**4*sv**4+su**4*sv**3+su**3*sv**4+su**3*sv**3-su**3*sv**2-su**2*sv**3-3*su**2*sv**2-su**2*sv-su*sv**2+su*sv+su+sv+1)
    assert set(focus)=={i0,i1}
    for q in (P(sv+1),P(su*sv+sv+1)):retained.remove(q)
    assert len(factors)==25 and len(pairs)-len(removed)==11 and len(retained)==12
    print('surviving collision comparisons',len(pairs)-len(removed),'projected factors',len(retained),flush=True)
    tangents(i1.as_expr(),su,sv)
    tested=0
    for i,H0 in enumerate(sorted(retained,key=lambda h:(max(sum(k) for k in h.keys()),str(h.as_expr())))):
        assert H0.degree(1)>0
        a,b,m0,m1=proofs[H0]
        if not m1:
            assert (a,b)==('B','AB')
            print('quadratic-only',i,a,b,H0.as_expr(),flush=True)
            assert H0.as_expr()==su**2*sv**2+su**2*sv+su*sv+sv+1
            Ds=(K.one-4*S[(0,)]*B[(0,)])-(K.one+2*K(u00)+2*K(u00*v00))**2
            assert not Ds.numer.rem(H0)
            assert not m0.numer.rem(H0)
            for name,num in [('plus',-K(u00)*(1+K(v00))),('minus',S[(0,)])]:
                d=modscreen(H0,num,B[(0,)])
                assert d is not None
                tested+=1
                print('split modular',i,name,d,flush=True)
            continue
        d=modscreen(H0,m0,m1,(1021,1031,101) if (a,b)==('C','CC') else (1009,))
        assert d is not None
        tested+=1
        print('modular',i,a,b,d,flush=True)
    assert tested==13
    a,b,P=2,3,101
    s=(1+a+a*b)%P;z=(1+pow(a,-1,P)+pow(a*b,-1,P))%P
    assert (s,z)==(9,69) and pow((1-4*s*z)%P,50,P)==100
    print('palindromic irreducibility witness',P,a,b,(1-4*s*z)%P,flush=True)

palindromic()
