"""Five collinear anchors and eight distances: exact remaining rank-one elimination.
Run python3 verify_five_rank_one.py with SymPy 1.14.0 (no floating point).
Rational bivariate factorizations, resultants and Sturm counts first; then
four exact specializations over the real quadratic field Q(sqrt(5)).
"""
from sympy.polys import ring, ZZ
from itertools import combinations, product
from collections import defaultdict,Counter
from functools import lru_cache

R,s,t=ring('s,t',ZZ)
old=[4*R.one,4*t**2,(t-1)**2,(t+1)**2,(s-1)**2,(s+1)**2,(s-t)**2,(s+t)**2]
def norm(f):
    if not f:return f
    g=f.primitive()[1]
    return -g if g.LC<0 else g
@lru_cache(None)
def fac(f):
    if not f:raise Exception('zero')
    return frozenset(norm(v) for v,k in f.factor_list()[1])
bad=set()
for a,b in combinations(old,2):bad.update(fac(norm(a-b)))
# In particular invalid fifth anchors and t=0,1 do not survive the rank-one assumptions.
@lru_cache(None)
def projection2(f,g):
    if not f.degree(0):return frozenset([norm(f.drop(0))])
    if not g.degree(0):return frozenset([norm(g.drop(0))])
    P=f.resultant(g)
    if not P:raise Exception(f,g,'unexpected common factor')
    return fac(norm(P))
def projection(f,g):
    return projection2(*sorted([f,g],key=str))
def factors_group(eq,banned):
    if any(not v for v in eq):return None
    return set().union(*(fac(norm(v)) for v in eq))-banned
from sympy import Poly
@lru_cache(None)
def viable(v):
    # Sturm count on (0,1), possible endpoints rejected by bad.
    return Poly(v.as_expr(),v.ring.symbols[0]).count_roots(0,1)>0 and v.evaluate(0,0)!=0 and v.evaluate(0,1)!=0
by_t=defaultdict(set);curves=defaultdict(set)
for i,j in product(range(8),repeat=2):
    # r_i at -1, r_j at +1, x=(r_i-r_j)/4,z=(r_i+r_j)/2-1.
    a,b=old[i],old[j]; X=a-b;Z=2*(a+b)-4; H=4*Z-X**2
    if not H:continue
    banned=bad|set(fac(norm(H)))
    groups=[factors_group([Z+4*c**2-2*c*X-4*w for w in old],banned) for c in (-t,t,s)]
    # A real off-line point satisfies one nonvanishing-polynomial factor in each nontrivial group.
    if any(not a for a in groups if a is not None):continue
    groups=[g for g in groups if g is not None]
    if not groups:raise Exception("generic candidate",i,j)
    groups.sort(key=len)
    for f in groups[0]:
        if not f.degree(0):
            U={norm(f.drop(0))}
        else:
            U=None
            for group in groups[1:]:
                if f in group:continue
                V=set().union(*(projection(f,g) for g in group))
                if U is None:U=V
                else:U=U&V
                if not U:break
            if U is None:
                curves[f].add((i,j));continue
        for v in U:
            if viable(v):by_t[v].add((i,j))

assert not curves, "unhandled parameter curve"
hist=Counter(map(len,by_t.values()))
assert hist=={1:17,2:22,7:1,8:1,9:2}, hist
print("Projected t-factors by number of ordered radius pairs:",dict(sorted(hist.items())))

from sympy import sqrt, Rational, expand, simplify
Zs,Ts=R.symbols
K=sqrt(5)
seen={}
for q,pairs in by_t.items():
    if len(pairs)<6:continue
    assert not curves
    ur=simplify(q.as_expr())
    alpha={Ts**2+4*Ts-1:K-2,2*Ts-1:Rational(1,2),5*Ts**2-1:K/5,3*Ts-1:Rational(1,3)}[ur]
    @lru_cache(None)
    def sf(v):
        pol=Poly(v.as_expr().subs(Ts,alpha),Zs,extension=K)
        if pol.is_zero:return None
        return frozenset(f.monic() for f,k in pol.factor_list()[1])
    oldfac=[sf(norm(a-b)) for a,b in combinations(old,2)]
    if any(f is None for f in oldfac):
        assert ur==3*Ts-1
        seen[str(q)]=('collision',len(pairs));continue
    bad2=set().union(*oldfac)
    by_s=defaultdict(set)
    for i,j in pairs:
        a,b=old[i],old[j];X=a-b;Z=2*(a+b)-4;H=4*Z-X**2
        hfac=sf(norm(H))
        if hfac is None:continue
        allowed=None
        for c in (-t,t,s):
            fs=[sf(norm(Z+4*c**2-2*c*X-4*w)) for w in old]
            if any(f is None for f in fs):continue
            val=set().union(*fs)-bad2-hfac
            allowed=val if allowed is None else val&allowed
            if not allowed:break
        if allowed is None:raise Exception("all-s profile",q,i,j)
        for poly in allowed:by_s[poly].add((i,j))
    highest=max(map(len,by_s.values()),default=0)
    seen[str(q)]=(len(by_s),highest,len(pairs))

assert seen=={'t**2 + 4*t - 1':(2,1,9),'2*t - 1':(0,0,9),
              '5*t**2 - 1':(0,0,7),'3*t - 1':('collision',8)},seen
print("Full exceptional specializations:",seen)
print("Maximum two possible radius pairs at any admissible (t,s); at most four off-line points.")
