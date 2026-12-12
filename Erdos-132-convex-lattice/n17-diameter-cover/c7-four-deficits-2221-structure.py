import sympy as sp
from itertools import product,permutations
from collections import Counter
x,y,z=sp.symbols('x y z')
u,v=x,y
def canonical(w):
    return min(r for perm in permutations('ABC') for u in [''.join(dict(zip('ABC',perm))[k] for k in w)] for r in (u,u[::-1]))
ws={canonical(''.join(w)) for w in product('ABC',repeat=6) if all(w.count(k)==2 for k in 'ABC')}
def closes(w):
    ex=[0,0,0];f=1;g=(x*y*z)**2
    for q in w:
        ex['ABC'.index(q)]+=1
        f+=x**ex[0]*y**ex[1]*z**ex[2]
        g+=x**(2-ex[0])*y**(2-ex[1])*z**(2-ex[2])
    return f,g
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

def normalize(a):
    while a and not a[-1]:a.pop()
    return a
def subq(a,b):
    return normalize([(a[i] if i<len(a) else Q(0))-(b[i] if i<len(b) else Q(0)) for i in range(max(len(a),len(b)))])
def remq(a,b):
    a=list(a)
    inv=b[-1]**-1
    while len(a)>=len(b):
        d=a[-1]*inv
        a=subq(a,[Q(0)]*(len(a)-len(b))+[d*q for q in b])
    return a
def gcdq(a,b):
    if len(a)<len(b):a,b=b,a
    while b:
        a,b=b,remq(a,b)
    if not a:return []
    inv=a[-1]**-1
    return [q*inv for q in a]

from itertools import combinations
def lm(f,g):
    F,G=sp.Poly(f,z),sp.Poly(g,z)
    return (F.nth(1)*G.nth(2)-F.nth(2)*G.nth(1),F.nth(2)*G.nth(0)-F.nth(0)*G.nth(2))
q=sp.Symbol('q')
K12=QQ.algebraic_field((sp.Poly(q**4-q**2+1,q),q))
R0,r0=ring('v',K12)
def mod12(f):
    return R0.from_dict({k:K12([QQ.convert(c) for c in sp.Poly(b,x).rem(sp.Poly(x**4-x**2+1,x)).all_coeffs()]) for k,b in sp.Poly(f,y).terms()})
def spec_exception(w,H,l,m):
    ll,mm=[sp.Poly(k,x,y).rem(H) for k in (l,m)]
    assert ll
    def proj(f):
        if f.degree(y)==0:return sp.Poly(f.as_expr(),x,domain=sp.QQ)
        return sp.Poly(sp.resultant(H.as_expr(),f.as_expr(),y),x,domain=sp.QQ)
    U=proj(ll)
    if mm:U=U.gcd(proj(mm))
    assert U
    factors=tuple(q.monic().as_expr() for q,_ in U.factor_list()[1])
    assert set(factors)<={x,x-1,x+1,x*x+1,x*x+x+1,x**4-x*x+1,x*x+x+sp.Rational(1,3),x+sp.Rational(1,2)}
    if x**4-x*x+1 in factors:
        assert w in ('ABACBC','ABCABC')
        assert mod12(l).gcd(mod12(m))==r0*(r0+1)
    return factors
def symbolic(F,G,H,word,l,m):
    Q.kernel=project(H)
    a=Q(project(sp.Poly(l,x,y)));b=Q(project(sp.Poly(m,x,y)))
    assert a
    Z=b*a**-1
    assert Z
    X,Y=Q(V(K(uu))),Q(vv)
    def evaluate(p):
        return sum(Q(project(sp.Poly(co,x,y)))*Z**j[0] for j,co in sp.Poly(p,z).terms())
    assert evaluate(F)==evaluate(G)==0
    turns=(X,Y,Z,(X*Y*Z)**-2)
    if len(set(turns))<4:return 'repeated step',None
    if turns.count(Q(-1)):return 'zero deficit',None
    q=dict(zip('ABC',turns[:3]))
    E=[(Q(1),Q(1))];pts=[(Q(0),Q(0))]
    for c in word:
        e=E[-1][0]*q[c];E.append((e,e**-1))
    for d in E[:-1]:pts.append(add(pts[-1],d))
    assert add(pts[-1],E[-1])==(Q(0),Q(0))
    L=list(dict.fromkeys(ns(P,Q0) for P,Q0 in combinations(pts,2)))
    assert Q(0) not in L
    return len(L),(L,pts,turns)
tot=Counter();CASE={}
for w in sorted(ws):
    f,g=closes(w)
    if w=='ABCCBA':
        assert f==g
        print(w+'D','palindromic',flush=True)
        continue
    assert sp.Poly(f,x,y,z).gcd(sp.Poly(g,x,y,z)).total_degree()==0
    R=sp.Poly(sp.resultant(f,g,z),x,y)
    l,m=lm(f,g)
    ans=[]
    for H,n in R.factor_list()[1]:
        if H.as_expr() in (x,y,x+1,y+1,x*x+x+1,x-y):
            ans.append('forbidden arc/equality')
        else:
            exceptional=spec_exception(w,H,l,m)
            j,stuff=symbolic(f,g,H,w,l,m);ans.append(j)
            print('component',w,H.degree_list(),exceptional,j,flush=True)
            if isinstance(j,int):CASE[w]=(w,H,l,m,stuff)
    print(w+'D',ans,flush=True)
    tot.update(ans)
assert len(ws)==11 and set(CASE)=={'AABBCC','ABACBC','ABACCB'}
assert tot=={'forbidden arc/equality':19,'repeated step':8,'zero deficit':1,9:1,11:2}
print('total nonpalindromic',sorted(tot.items(),key=str))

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
    factors=set()
    for i,j,g in pairs:
        p0=norm0(g)
        f0=[q.monic() for q,_ in p0.factor_list()[1]]
        factors.update(f0)
        print('collision',i,j,max(sum(t) for t in p0.keys()),len(f0),flush=True)
    print('palindromic projected factors',len(factors))
    a,b,P=2,3,101
    s=(1+a+a*b)%P;z=(1+pow(a,-1,P)+pow(a*b,-1,P))%P
    assert (s,z)==(9,69) and pow((1-4*s*z)%P,50,P)==100
    print('palindromic irreducibility witness',P,a,b,(1-4*s*z)%P,flush=True)

palindromic()
