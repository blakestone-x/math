"""Literal (large) A264947 recurrence generator. Requires Python 3.10+ and SymPy 1.14.
Default: small algebraic self-checks. --full: formulas (3)-(7), not benchmarked;
full symbolic expansion is expected to be extremely expensive.
"""
from functools import lru_cache
from itertools import combinations
from math import prod
import sys
import sympy as S
from sympy.polys.matrices import DomainMatrix

X=S.symbols('x1:5')
u,n,z=S.symbols('u n z')
PATS=((0,0,0,4),(0,0,1,3),(0,0,2,2),(0,1,1,2))
pairs=list(combinations(range(4),2))
l0=(*X[:3],-sum(X[:3]))
def elem(X,k): return sum(prod(t) for t in combinations(X,k))
e2,e3,e4=-elem(l0,2),elem(l0,3)/2,-prod(l0)/3
F0=S.discriminant(z**4-X[3]*z**3+e2*z**2-e3*z+e4,z)
H0=tuple(l0[i]-l0[j] for i,j in pairs)
C=tuple(q**3+X[3]*q**2+e2*q+e3-prod(l0[j] for j in range(4) if j!=i)/3
        for i,q in enumerate(l0))
def h0(r):
    return F0*prod(l0)*prod(x**a for x,a in zip(C,r))*prod(
        h**(4-r[i]-r[j]) for h,(i,j) in zip(H0,pairs))
def G(j): return sum(q*j**i for i,q in enumerate(X))
def data(t):
    F=(1-t)*F0+t*sum(q**12 for q in X)
    ls=(*l0[:3],(1-t)*l0[3]+t*G(1))
    hs=tuple((1-t)*h+t*G(i+2) for i,h in enumerate(H0))
    return F,ls+hs
def mono(k,d):
    if k==1:
        yield (d,)
    else:
        for i in range(d+1):
            for rest in mono(k-1,d-i): yield (i,*rest)
def term(q,m): return prod(x**i for x,i in zip(q,m))
def grad(f): return tuple(f.diff(x) for x in X)
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def unit(j): return tuple(S.Integer(i==j) for i in range(4))
def cross(r,s,t):
    M=S.Matrix([r,s,t])
    return tuple((-1)**j*M[:,[k for k in range(4) if k!=j]].det() for j in range(4))
def scale(c,p): return tuple(c*q for q in p)
def axes(b): return tuple(x for i,x in enumerate(X) if i!=b)
def selected(t,b):
    """The 36+9*33+528 columns from section 4 in order."""
    F,D=data(t)
    lines=[f for i,f in enumerate(D) if i!=b]
    F1,D1=data(S.S.One)
    lines1=[f for i,f in enumerate(D1) if i!=b]
    dF=grad(F)
    ax=[j for j in range(4) if j!=b]
    for i,j in combinations(range(9),2):
        s=next(s for s in range(4) if cross(grad(lines1[i]),grad(lines1[j]),unit(s))[b]!=0)
        fac=F*prod(q for k,q in enumerate(lines) if k not in (i,j))
        yield scale(fac,cross(grad(lines[i]),grad(lines[j]),unit(s))),G(8)**21
    for i in range(9):
        fac=prod(q for k,q in enumerate(lines) if k!=i)
        dep=next(j for j in ax if grad(lines1[i])[j]!=0)
        a,c=[j for j in ax if j!=dep]
        for s,r in ((c,21),(a,10)):
            p=scale(fac,cross(dF,grad(lines[i]),unit(s)))
            for j in range(r+1): yield p,X[a]**j*X[c]**(21-j)
    for m in mono(3,31):
        j=next(j for j in range(3) if m[j]>=11)
        i=ax[j]
        p=scale(prod(lines),tuple(dF[i]*a-dF[b]*c for a,c in zip(unit(b),unit(i))))
        yield p,term(axes(b),[w-11*(k==j) for k,w in enumerate(m)])
def column(p,m,b):
    return S.Poly((p[b]*m).subs(X[b],0),*axes(b)).as_dict()
@lru_cache(None)
def inverse(b):
    cols=[]; vectors=[]
    for p,m in selected(u,b):
        cols.append(column(p,m,b))
        vectors.append(scale(m,p))
    assert len(cols)==861
    M=S.Matrix([[v.get(k,0) for v in cols] for k in mono(3,40)])
    return DomainMatrix.from_Matrix(M).to_field().inv().to_Matrix(),vectors
def decompose(h,b):
    inv,V=inverse(b)
    f=S.Poly(h.subs(X[b],0),*axes(b))
    c=inv*S.Matrix([f.coeff_monomial(k) for k in mono(3,40)])
    p=tuple(S.cancel(sum(a*v[i] for a,v in zip(c,V))) for i in range(4))
    return p,S.cancel((h-p[b])/X[b])
def shift(h,b,a,m):
    F,D=data(u)
    p,g=decompose(h,b)
    A=D[a]
    ans=sum((A*q).diff(x) for x,q in zip(X,p))
    ans-=S.Rational(3,2)*A*dot(p,grad(F))/F
    for i,q in enumerate(D):
        if i!=b: ans+=A*(m[i]-2 if i<4 else -3)*dot(p,grad(q))/q
    return S.cancel(A*g+ans/(2-m[b]))
def applyP(h,r):
    m=[n*(i-1) for i in r]
    shifts=[]
    for b,a in zip([i for i,x in enumerate(r) if x==0],
                   [i for i,x in enumerate(r) for _ in range(x-1)]):
        shifts.append((b,a,tuple(m)))
        m[b]-=1; m[a]+=1
    for b,a,m in reversed(shifts): h=shift(h,b,a,m)
    return S.cancel(-3*(n+2)**3*h)
def rows():
    # v_{j+1}(n)=v_j(n+1)P(n); each block is represented as a form.
    H=list(map(h0,PATS))
    c=S.S.One
    for j in range(49366):
        out=[]
        for h in H:
            f=S.Poly(h,*X)
            out.extend(f.coeff_monomial(k) for k in mono(4,40))
        yield out+[c]
        if j<49365:
            H=[applyP(h.subs(n,n+1),r) for h,r in zip(H,PATS)]
            c=S.expand(-3*(n+2)**3*c.subs(n,n+1))
def specialize(q):
    data=[]
    for f in q:
        a,b=map(lambda x:S.Poly(x,u),S.cancel(f).as_numer_denom())
        if a.is_zero: data.append((S.oo,S.S.Zero)); continue
        i,j=a.terms()[-1],b.terms()[-1]
        data.append((i[0][0]-j[0][0],S.cancel(i[1]/j[1])))
    s=min(i for i,v in data)
    assert s!=S.oo
    return [S.expand(v*S.rf(n+2,j)**3) if i==s else S.S.Zero
            for j,(i,v) in enumerate(data)]
def extract(seq):
    V=[]
    for row in seq:
        V.append(row)
        M=DomainMatrix.from_Matrix(S.Matrix(V)).to_field()
        _,piv=M.rref()
        r=len(V)-1
        if len(piv)==r:
            R=S.Matrix(V)[:,list(piv)]
            q=[(-1)**i*R[[k for k in range(r+1) if k!=i],:].det(method='domain-ge')
               for i in range(r+1)]
            return specialize(q)
    raise ValueError('no relation')
if __name__=='__main__':
    if '--full' in sys.argv:
        for j,c in enumerate(extract(rows())):print(j,c)
    else:
        assert len(list(mono(3,40)))==861 and len(list(mono(4,40)))==12341
        assert S.Poly(F0,*X).total_degree()==12
        assert extract([[1,0],[0,u],[n,u]])==[-n,-(n+2)**3,S.expand(S.rf(n+2,2)**3)] or all(
           S.expand(a-b)==0 for a,b in zip(extract([[1,0],[0,u],[n,u]]),
                    [-n,-(n+2)**3,S.rf(n+2,2)**3]))
        assert specialize([1/u,-1/u**2,1])==[0,S.expand(-(n+2)**3),0]
        for b in range(3):
            f,d=data(S.S.One)
            for p,m in [next(selected(S.S.One,b))]:
                assert len(p)==4 and S.Poly(m,*X).total_degree()==21
                assert all(S.cancel(dot(p,grad(y))/y).as_numer_denom()[1]==1
                           for i,y in enumerate(d) if i!=b)
        print('PASS form dimensions, discriminant degree, sample tangency, minor and Laurent extraction.')
