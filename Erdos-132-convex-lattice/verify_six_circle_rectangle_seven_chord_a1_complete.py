from itertools import combinations, product
from sympy.polys.rings import ring
from verify_six_circle_rectangle_seven_chord_reduction import ints,a,sig,bad

from sympy import Poly, Symbol, QQ
from collections import Counter, defaultdict
from fractions import Fraction
S,z=ring('q',QQ)
z0=Symbol('q')
def at_one(f):return S.from_dict(f.evaluate(a,QQ.one))
cache={}
gg={}
for f,g in ints.values():
    k,j=sig(f),sig(g)
    if k not in cache:cache[k]=at_one(f)
    if j not in cache:cache[j]=at_one(g)
    h=cache[k].gcd(cache[j])
    assert h
    if not h.is_ground:gg[sig(h.monic().sqf_part())]=h.monic().sqf_part()

all_factors={}
for h in gg.values():
    for r,e in h.factor_list()[1]:
        r=r.monic()
        all_factors[sig(r)]=r
guards=[at_one(p) for p in bad]
assert all(guards)
physical=[h for h in all_factors.values() if all(g.rem(h) for g in guards)]
print('a1 gcd count',len(gg),'raw total degree',sum(r.degree() for r in all_factors.values()),
      'physical degree',sum(r.degree() for r in physical),flush=True)
forms={}
def invert(h):
    return h.compose(z,1-z).monic()
for h in physical:
    j=invert(h)
    P=Poly.from_dict(dict(h),z0,domain=QQ)
    if not P.count_roots():continue
    k=min(sig(h),sig(j))
    forms[k]=h if k==sig(h) else j
print('a1 exact polynomial orbits',len(forms),Counter(h.degree() for h in forms.values()),flush=True)

def exact_fiber(h):
    if h.degree()==1:
        K=QQ;u=-h.get((0,),QQ.zero)
    else:
        K=QQ.algebraic_field((Poly.from_dict(dict(h),z0,domain=QQ),z0))
        u=K.unit
    one=K.one;zero=K.zero
    D0=u*u-u+one;H0=K(3)
    b0=2*D0-H0;c0=D0-u*H0;cm0=b0-c0
    trace=[cm0-b0,cm0,b0,c0,c0-b0]
    C=[D0,2*D0,D0,cm0,b0,c0]
    E=[-2*D0,zero,2*D0,2*(u-D0+one),2*(2*u-one),2*(u*u-one)]
    oldlist=[one,H0]+[2-v/D0 for v in trace]
    old=set(oldlist)
    assert D0 and len(old)==7 and zero not in old
    C=[v/(2*D0) for v in C];E=[v/(2*D0) for v in E]
    assert all(x*x+H0*y*y/4==one for x,y in zip(C,E))
    U=[(2*x,H0*y/2) for x,y in zip(C,E)]
    def sd(v,w):
        x=v[0]-w[0];y=v[1]-w[1]
        return x*x/4+y*y/3
    assert {sd(v,w) for v,w in combinations(U,2)}==old
    opts={}
    for i,j,k in ((0,1,4),(0,2,5),(1,2,3)):
        cj,ck=C[j]-C[i],C[k]-C[i]
        ej,ek=E[j]-E[i],E[k]-E[i]
        G=cj*ek-ck*ej
        assert G
        p,r,s,t=ek/G,-ej/G,-ck/G,cj/G
        for c1,c2,c3 in product(oldlist,repeat=3):
            L,M=c1-c2,c1-c3
            X,Y=p*L+r*M,s*L+t*M
            A=c1+C[i]*X+E[i]*Y
            if A in (one,2*one) or A-one!=X*X/4+Y*Y/3:continue
            V=(X,Y)
            assert [sd(V,U[v]) for v in (i,j,k)]==[c1,c2,c3]
            ns={sd(V,W) for W in U}-old
            if len(ns)>1:continue
            W=(b0*X/(2*D0)+E[4]*Y,3*E[4]*X/4-b0*Y/(2*D0))
            assert ({sd(W,Z) for Z in U}-old)==ns
            new=next(iter(ns),None)
            for Z in V,W:
                if Z in opts:assert opts[Z]==new
                opts[Z]=new
    opts[zero,zero]=None if one in old else one
    wildcard=[V for V,n in opts.items() if n is None]
    Ns={one}|{n for n in opts.values() if n is not None}|{sd(V,W) for V,W in combinations(wildcard,2)}
    cap=0
    for n in Ns:
        live=[V for V,m in opts.items() if m is None or m==n]
        es=set()
        for V,W in combinations(live,2):
            if sd(V,W) in old|{n}:es.add((V,W))
        for k in range(cap+1,len(live)+1):
            if any(all((V,W) in es for V,W in combinations(S,2)) for S in combinations(live,k)):cap=k
    return cap,len(opts)

observed=Counter(); caps={}
for j,h in enumerate(forms.values()):
    cap,num=exact_fiber(h)
    observed[(h.degree(),cap)]+=1
    caps[sig(h)]=h,cap
    if j%15==14 or cap>2:print('exact a1 fiber',j,h,cap,num,flush=True)
print('exact a1 degree/cap histogram',sorted(observed.items()),flush=True)

assert len(gg)==242
assert sum(r.degree() for r in all_factors.values())==350
assert sum(r.degree() for r in physical)==337
assert len(forms)==57
assert Counter(h.degree() for h in forms.values())==Counter({1:3,2:15,3:14,4:25})
assert observed==Counter({(1,2):3,(2,2):7,(2,3):5,(2,4):3,(3,2):14,(4,2):25})
assert {sig(h) for h,cap in caps.values() if cap==4}=={
    sig(h) for h in [z*z+5*z-2,z*z+2*z-1,z*z+8*z-2]}
assert {sig(h) for h,cap in caps.values() if cap==3}=={
    sig(h) for h in [z*z+z/2-2,z*z+2*z-QQ(7,2),z*z+z/2-QQ(7,2),z*z+QQ(7,2)*z-QQ(1,2),z*z-2]}
