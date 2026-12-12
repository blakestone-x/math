"""Exact finite checks for h=6, e_h=6. Python 3 and SymPy 1.14."""
from itertools import combinations, product
from collections import Counter

def graph_check():
    V = range(6)
    pairs = list(combinations(V, 2))
    def crosses(a, b):
        i,j = a
        k,l = b
        return i < k < j < l or k < i < l < j
    from collections import defaultdict
    stats=Counter()
    examples = defaultdict(list)
    def diag(p,q):
        i,j,k,l=sorted(p+q)
        return (i,k),(j,l)
    for m in range(3,6):
        for G in combinations(pairs,m):
            adj = [set() for i in V]
            for a,b in G:
                adj[a].add(b)
                adj[b].add(a)
            if not all(1 <= len(a) <= 2 for a in adj):
                continue
            if not all(set(a)&set(b) or crosses(a,b) for a,b in combinations(G,2)):
                continue
            for e in (6,):
                for M in combinations([p for p in pairs if p not in G],e):
                    if any(not set(a)&set(b) and not crosses(a,b) and not all(p in G for p in diag(a,b)) for a,b in product(G,M)):continue
                    if any(not set(a)&set(b) and not crosses(a,b) and not any(p in G for p in diag(a,b)) for a,b in combinations(M,2)):continue
                    isvalid=True
                    for u in V:
                        fan = [tuple(sorted((u,(u+i)%6))) for i in range(1,6)]
                        fan = [p for p in fan if p in G+M]
                        if any(p in M for p in fan[1:-1]):isvalid=False;break
                    if not isvalid:continue
                    stats[m,e]+=1
                    examples[m,e].append((G,M))
    assert stats == {(3,6):1}
    G,M=examples[3,6][0]
    assert all(j-i==3 for i,j in G) and all(j-i in (2,4) for i,j in M)
    print("hull masks:",G,M)
graph_check()

# Exact symbolic coordinates and the ten lower squared lengths.
import sympy as S
from itertools import combinations
from collections import defaultdict,Counter
t,z=S.symbols('t z')
x=(t*t-6*t+6)/(t*t-6)
y=3+t*(x-1)
r=S.cancel(-2/(1+y))
assert S.cancel(r*r*(1+3*x*x)-2*r-2)==0
def rot(p):
    a,b=p; return S.cancel((-a-3*b)/2),S.cancel((a-b)/2)
def orbit(p):return [p,rot(p),rot(rot(p))]
def dist(A,B):
    a,b=A;c,d=B;return S.cancel((a-c)**2+3*(b-d)**2)
U=orbit((S.Integer(1),S.Integer(0)))
V=orbit((S.cancel((1-3*x*x)/(1+3*x*x)), S.cancel(2*x/(1+3*x*x))))
J=orbit((r,S.cancel(r*x)))
Q=(1-6*z/(1+3*z*z),(1-3*z*z)/(1+3*z*z))
base=[dist(U[0],V[0]),dist(U[0],V[2]),dist(J[0],U[1]),dist(J[0],U[2])]
q=[dist(Q,p) for p in U[1:]+V]
def diff(a,b):return S.Poly(S.cancel(a-b).as_numer_denom()[0],z,t)
def factors(p):return S.factor_list(p)[1]
def rank(es):
    c=list(range(10))
    for i,j in es:
        a,b=c[i],c[j]
        c=[a if k==b else k for k in c]
    return 10-len(set(c))
from math import isqrt
from functools import lru_cache

# Closed rational interval arithmetic. No float enters a comparison.
class Box:
    def __init__(self,l,h=None):
        self.l=S.Rational(l)
        self.h=S.Rational(l if h is None else h)
        assert self.l<=self.h
    def __add__(self,b):
        b=box(b)
        return Box(self.l+b.l,self.h+b.h)
    __radd__=__add__
    def __neg__(self):return Box(-self.h,-self.l)
    def __sub__(self,b):return self+-box(b)
    def __rsub__(self,b):return box(b)+-self
    def __mul__(self,b):
        b=box(b)
        u=[a*v for a in (self.l,self.h) for v in (b.l,b.h)]
        return Box(min(u),max(u))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=box(b)
        assert b.l*b.h>0
        return self*Box(1/b.h,1/b.l)
    def __rtruediv__(self,b):return box(b)/self
    def __pow__(self,n):
        a=Box(1)
        for _ in range(n):a=a*self
        return a
    def sqrt(self):
        assert self.l>=0
        u=10**25
        return Box(S.Rational(isqrt(int(self.l*u*u)),u),S.Rational(1+isqrt(int(self.h*u*u)),u))
def box(b):return b if isinstance(b,Box) else Box(b)
def evalbox(f,T,Z):
    return sum((Z**a)*(T**b)*c for (a,b),c in f.terms())
@lru_cache(None)
def intervals(f,lo,hi):
    f=S.Poly(f.as_expr(),f.gens[0],domain=S.ZZ)
    assert f.is_irreducible
    # Canonical irreducible, unique isolating intervals across orientations.
    if f.LC()<0:f=-f
    return [v for v,k in f.intervals(eps=S.Rational(1,10**25),inf=lo,sup=hi)]


# Color coincidences, z elimination, then real-root boxes.
def go(i):
    d=base+q+[dist(Q,J[i])]
    diffs={ij:diff(d[ij[0]],d[ij[1]]) for ij in combinations(range(10),2)}
    constraints=[diff(D,k) for D in d for k in [0,3]]
    removed={p for f in constraints for p,m in factors(f)}
    removed.add(S.Poly(t-2,z,t))
    eq=defaultdict(set)
    for ij,p in diffs.items():
        for f,m in factors(p):
            if f not in removed:eq[f].add(ij)
    print('orientation',i,'factors',len(eq))

    L=list(eq);edges=list(eq.values())
    @lru_cache(None)
    def interior(P):
        if P==S.Poly(t-2,t) or P==S.Poly(t*t-6*t+6,t):return False
        return bool(P.count_roots(S.Rational(12679,10000),S.Rational(2)))
    def elim(P,R):
        if P.degree(z)==0 and R.degree(z)==0:return []
        E=P.resultant(R)
        assert E
        return [f for f,m in S.factor_list(E)[1] if interior(f)]
    byroot=defaultdict(list)
    for a,b in combinations(range(len(L)),2):
        for f in elim(L[a],L[b]):byroot[f].append((a,b))
    print('resultant factors',len(byroot))
    good=0
    vals=defaultdict(list)
    for f,es in byroot.items():
        if rank(set().union(*(edges[j] for pair in es for j in pair)))<3:continue
        var=[j for j,p in enumerate(L) if p.degree(z)==0 and S.Poly(p.as_expr(),t)==f]
        active={j for pair in es for j in pair}-set(var)
        pooled=set().union(*(edges[j] for j in var))
        ok=False
        for a in active:
            if rank(pooled|edges[a])>=3:
                vals[f].append((a,));ok=True
        for a,b in es:
            if a not in active or b not in active:continue
            if rank(pooled|edges[a]|edges[b])>=3:
                vals[f].append((a,b));ok=True
            else:
                for c in active:
                    if c>b and (a,c) in es and (b,c) in es and rank(pooled|edges[a]|edges[b]|edges[c])>=3:
                        vals[f].append((a,b,c));ok=True
        if ok:good+=1
    print('good t',good,'systems',sum(map(len,vals.values())))
    assert all(rank(es)<=2 for es in edges)
    for f,js in vals.items():
        for tb in intervals(f,S.Rational(12679,10000),2):
            T=Box(*tb)
            for idx in js:
                p=L[idx[0]]
                fp=S.Poly(f.as_expr(),t,z)
                zp=fp.resultant(S.Poly(p.as_expr(),t,z))
                assert zp
                for g,m in factors(zp):
                    for zb in intervals(g,S.Rational(1,3),1):
                        Z=Box(*zb)
                        if not all(contains_zero(evalbox(L[j],T,Z)) for j in idx):continue
                        H=geometry(T)[0]
                        P=single(Z)
                        if any(val(P,h).l>=3 for h in H[1:]):continue
                        cand[tb].add((i,g,zb))
def contains_zero(v):return v.l<=0<=v.h
def single(Z):return 1-6*Z/(1+3*Z*Z),(1-3*Z*Z)/(1+3*Z*Z)
def val(p,q):
    a,b=p;c,d=q
    return (a-c)**2+3*(b-d)**2
def orb(p):
    a,b=p
    return [p,((-a-3*b)/2,(a-b)/2),((-a+3*b)/2,(-a-b)/2)]
def geometry(T):
    X=(T*T-6*T+6)/(T*T-6)
    H=orb((Box(1),Box(0)))+orb(((1-3*X**2)/(1+3*X**2),2*X/(1+3*X**2)))
    R=-2/(1+3+T*(X-1))
    X2=(1-X)/(1+3*X)
    R2=-2/(1+(3+6*X2**2).sqrt())
    return H,orb((R,R*X))+orb((R2,-R2*X2))
cand=defaultdict(set)
for i in range(3):go(i)

# Count weighted subsets in each retained t interval.
def search(tb,Sols):
    T=Box(*tb)
    H,Js=geometry(T)
    J0=Js[0]
    def refl(p):
        a,b=p;c,d=H[3]
        return c*a+3*d*b,d*a-c*b
    Pts=[(P,2) for P in Js]
    for i,g,zb in sorted(Sols,key=lambda item:(item[0],item[2])):
        P=orb(single(Box(*zb)))[-i]
        Pts.extend([(P,1),(refl(P),1)])
    base0=[val(H[0],H[j]) for j in [3,5]]+[val(J0,h) for h in H[1:3]]
    costs=[]
    for p,w in Pts:
        ds=[val(p,h) for h in H]
        lower=sorted(v.l for v in ds)
        upper=sorted(v.h for v in ds)
        costs.append([Box(l,h) for l,h in zip(lower[:6-w],upper[:6-w])])
    pair={(i,j):val(Pts[i][0],Pts[j][0]) for i in range(len(Pts)) for j in range(i)}
    def count(vs):
        end=None; n=0
        for v in sorted(vs,key=lambda v:v.h):
            if end is None or v.l>end:
                n+=1;end=v.h
        return n
    best=0
    def extend(bag,vs,score):
        nonlocal best
        best=max(score,best)
        for i in range(bag[-1]+1,len(Pts)):
            nxt=vs+costs[i]+[pair[i,j] for j in bag]
            if count(nxt)<=7:extend(bag+[i],nxt,score+Pts[i][1])
    extend([0],base0,2)
    print('t bin (lower endpoint x 10^8 floored)',int(tb[0]*10**8),'slots',len(Pts),'spoke cap',best)
    assert best<14
    return best
assert all(a[1]<b[0] for a,b in combinations(sorted(cand),2))
print('retained t intervals',len(cand))
print('caps',sorted(Counter(search(tb,Sols) for tb,Sols in sorted(cand.items())).items()))
