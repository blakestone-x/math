import sympy as sp
from itertools import combinations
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
    retained=set();factors=set();focus=None
    for i,j,g in pairs:
        p0=norm0(g)
        f0=[q.monic() for q,_ in p0.factor_list()[1]]
        factors.update(f0)
        if (i,j)==('A','BC'):focus=f0
        if (i,j) not in removed:retained.update(f0)
    su,sv=UV.symbols
    def P(a):return UV.from_expr(a).monic()
    i0=P(su**2-su*sv+sv**2)
    i1=P(su**4*sv**4+su**4*sv**3+su**3*sv**4+su**3*sv**3-su**3*sv**2-su**2*sv**3-3*su**2*sv**2-su**2*sv-su*sv**2+su*sv+su+sv+1)
    assert set(focus)=={i0,i1}
    for q in (P(sv+1),P(su*sv+sv+1)):retained.remove(q)
    assert len(factors)==25 and len(pairs)-len(removed)==11 and len(retained)==12
    print('surviving collision comparisons',len(pairs)-len(removed),'projected factors',len(retained),flush=True)
    tangents(i1.as_expr(),su,sv)
    pos=Q(p)+Q(p)**-1-Z-Z**-1-Q(1)
    neg=Q(p)+Q(p)**-1+Z+Z**-1+Q(1)
    for name,j in [('physical sign',pos),('wrong sign',neg)]:
        ni=norm0(j)
        fs={f.monic() for f,n in ni.factor_list()[1]}
        assert len(fs)==1 and fs<=retained
        print(name,[f.as_expr() for f in fs],flush=True)
        if name=='wrong sign':retained.difference_update(fs)
    assert len(retained)==11
    print('physically retained factors',len(retained),flush=True)
    a,b,P=2,3,101
    s=(1+a+a*b)%P;z=(1+pow(a,-1,P)+pow(a*b,-1,P))%P
    assert (s,z)==(9,69) and pow((1-4*s*z)%P,50,P)==100
    print('palindromic irreducibility witness',P,a,b,(1-4*s*z)%P,flush=True)

palindromic()
