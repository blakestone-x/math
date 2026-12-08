from itertools import combinations, combinations_with_replacement
from collections import Counter, defaultdict
from sympy import QQ
from sympy.polys.rings import ring
from verify_six_circle_antipodal_seven_chord_reduction_v2 import O,D,a,q,curves,ints,intersect,bad,sig

curve_flags=Counter()
for f,rows in curves.values():
    assert len(rows)==1
    x0,y0,z0,n=rows[0]
    z1,z2=n
    d0=x0*x0+y0*y0-a*x0*y0
    h0=z0*z0*(4-a*a)
    cent=[D-O0 for O0 in O]+[z2-z1]
    opp=[d0*D-h0*O0 for O0 in O]+[d0*z2-h0*z1]
    assert all(g.rem(f) for g in cent+opp)
    for g in cent:intersect(f,g)
    curve_flags['generic opposite and center require a new event']+=1
print('refined center ledger',len(ints),dict(curve_flags), flush=True)

from sympy import Poly,Symbol
E,x=ring('x',QQ)
xx=Symbol('x')
res={}
fibres={}
cacheP={}
fcache={}
def real_project(h):
    k=sig(h)
    if k not in cacheP:
        P=Poly.from_dict(dict(h),xx,domain=QQ)
        cacheP[k]=bool(P.count_roots(-2,2)>0 and h.evaluate(x,-2) and h.evaluate(x,2))
    return cacheP[k]

for f,g in ints.values():
    if f.degree(q)==0 and g.degree(q)==0:continue
    if f.degree(q)==0:p=E.from_dict({(j,):c for (i,j),c in f.items()})
    elif g.degree(q)==0:p=E.from_dict({(j,):c for (i,j),c in g.items()})
    else:
        r=f.resultant(g)
        if not isinstance(r,dict):
            assert r
            continue
        assert r and all(len(e)==1 for e in r)
        p=E.from_dict(r)
    if p.is_ground:continue
    p=p.sqf_part().monic(); k=sig(p)
    if k not in fcache:
        fcache[k]=[h.monic() for h,e in p.factor_list()[1] if real_project(h.monic())]
    for h in fcache[k]:
        fibres.setdefault(sig(h),(h,[]))[1].append((f,g))
print('projected',len(fibres),'distinct resultants',len(fcache),'by degree',Counter(h.degree() for h,L in fibres.values()),'links',sum(len(L) for h,L in fibres.values()),'max links',max(len(L) for h,L in fibres.values()),flush=True)

from itertools import combinations
from collections import Counter,defaultdict
def geometry_mod(a,b,c,p,exact_graph=False):
    # Signed pins, not residue orbit coordinates, are vertex IDs.
    D=[4,(2+a)%p,(2-a)%p,(2+b)%p,(2-b)%p,(2+c)%p,(2-c)%p]
    old=set(D)
    T={(0,1):a,(0,2):b,(1,2):c}
    def tr(i,j):return T[tuple(sorted((i,j)))]
    if 0 in old or len(old)!=7:return None
    Ps=defaultdict(list)
    for d,e in combinations_with_replacement(range(7),2):
        S=(D[d]+D[e])%p
        if S != 4:Ps[S].append((d,e,(D[e]-D[d])%p))
    # A valid real nonunit/uncentered mean can reduce to 2 or 4.
    Ps[4]=[(d,e,(D[e]-D[d])%p) for d,e in combinations_with_replacement(range(7),2)
           if (D[d]+D[e])%p==4 and {d,e} not in ({1,2},{3,4},{5,6})]
    # Do NOT remove S=2, S=4 unless a formal unit pair.
    arms=[]
    def emit(v,wild,opts):
        if wild or opts:arms.append((v,wild,set(opts)))
    half=pow(2,-1,p)
    for i,j in combinations(range(3),2):
        k=3-i-j
        t,r,s=tr(i,j),tr(i,k),tr(j,k)
        H=(4-t*t)%p
        if not H:return None
        Hi=pow(H,-1,p)
        U=(2*r-t*s)*Hi%p
        V=(2*s-t*r)*Hi%p
        for S,lines in Ps.items():
            want=2*(S-2)*H%p
            for d,e,P in lines:
                for u,v,Q0 in lines:
                    for sign in ((1,) if u==v or d==e else (-1,1)):
                        if d==e and u==v:continue
                        Q=sign*Q0%p
                        if (P*P+Q*Q-t*P*Q)%p!=want:continue
                        Z=(U*P+V*Q)%p
                        R,R1=(S+Z)*half%p,(S-Z)*half%p
                        if R!=R1 and R not in old and R1 not in old:continue
                        opts=set()
                        if R in old:opts.add(R1)
                        if R1 in old:opts.add(R)
                        if R==R1:opts.add(R)
                        vec=[None]*3;vec[i]=P;vec[j]=Q;vec[k]=Z
                        emit(tuple(vec[:2]),(i,j)==(0,1) and R in old and R1 in old,opts)
        for eps in (-1,1):
            J=(r+eps*s)%p
            if not J:return None
            Qfac=(2+eps*t)*pow(J,-1,p)%p
            for S,lines in Ps.items():
                want=2*(S-2)*J*J%p
                for d,e,P in lines:
                    if d==e:continue
                    if (P*P*(2+eps*t))%p!=want:continue
                    Q=P*Qfac%p
                    R,R1=(S+Q)*half%p,(S-Q)*half%p
                    opts=set()
                    if R in old:opts.add(R1)
                    if R1 in old:opts.add(R)
                    vec=[None]*3;vec[i]=Q;vec[j]=eps*Q%p;vec[k]=P
                    emit(tuple(vec[:2]),False,opts)
    common=defaultdict(set)
    W=set()
    for i,(v,wild,opts) in enumerate(arms):
        if wild:W.add(i)
        else:
            for n in opts:common[n].add(i)
    cap=len(W)+max(map(len,common.values()),default=0)
    unshared=len(arms)
    if not exact_graph:return cap,unshared
    signed=[v for (x,y),wild,opts in arms for v in ((x,y),(-x,-y))]
    center=len(signed);signed+=[(0,0)]
    def dist(i,j):
        x,y=signed[i];u,v=signed[j]
        X=x-u;Y=y-v
        return (X*X+Y*Y-a*X*Y)*Hi0%p
    Hi0=pow(4*(4-a*a)%p,-1,p)
    ns=set(common)|{1}|{dist(i,j) for i,j in combinations([v for k in W for v in (2*k,2*k+1)],2)}
    if 1 in old:
        ns.update(dist(center,v) for k in W for v in (2*k,2*k+1))
    edges={}
    ans=0
    def clique(C, count=0):
        nonlocal ans
        while C:
            if len(C)+count<=ans:return
            i=C.pop()
            clique({j for j in C if j in edges[i]},count+1)
        ans=max(ans,count)
    for n in ns:
        V=[v for k in W|common.get(n,set()) for v in (2*k,2*k+1)]
        if 1 in old or n==1:V.append(center)
        edges={i:set() for i in V}
        for i,j in combinations(V,2):
            delta=dist(i,j)
            if delta in old or delta==n:
                edges[i].add(j);edges[j].add(i)
        clique(set(V))
    return ans,cap,unshared

from sympy import primerange
from functools import lru_cache
import math
def h_poly(h):
    return Poly.from_dict(dict(h),xx,domain=QQ)
def field_at(h):
    if h.degree()==1:
        K=QQ
        t=K.convert(-h.get((0,),QQ.zero))
    else:
        K=QQ.algebraic_field((h_poly(h),xx))
        t=K.unit
    S,z=ring('z',K)
    pw=[K.one]
    for k in range(1,100):pw.append(pw[-1]*t)
    def pl(P):
        V={}
        for (i,j),c in P.items():
            V[i,]=V.get((i,),K.zero)+K.convert(c)*pw[j]
        return S.from_dict(V)
    return K,S,pl

def q_factors(h,L):
    K,S,pl=field_at(h)
    f=S.one
    fc={}
    for C,G in L:
        k,j=sig(C),sig(G)
        if k not in fc:fc[k]=pl(C)
        if j not in fc:fc[j]=pl(G)
        g=fc[k].gcd(fc[j])
        assert g
        if not g.is_ground:f=f.lcm(g.sqf_part().monic())
    if f.is_ground:return []
    for C in bad:
        g=pl(C)
        if not g:return []
        Dg=f.gcd(g)
        if not Dg.is_ground:f=f.exquo(Dg)
        if f.is_ground:return []
    return [g.monic() for g,e in f.factor_list()[1]]

def evalmod(coeffs,t,p):
    r=0
    for x in coeffs:r=(r*t+x)%p
    return r
def modint(c,p):
    return int(c.numerator)%p*pow(int(c.denominator)%p,-1,p)%p
def coefs(h):
    a=h.degree()
    return [h.get((i,),QQ.zero) for i in range(a,-1,-1)]
def gcoefs(g):
    K=g.ring.domain
    if K==QQ:return [[x] for x in coefs(g)]
    return [g.get((i,),K.zero).to_list() for i in range(g.degree(),-1,-1)]
def get_roots(coeff,p):
    if len(coeff)==2:
        return [(-coeff[1]*pow(coeff[0],-1,p))%p]
    if len(coeff)==3:
        delta=(coeff[1]*coeff[1]-4*coeff[0]*coeff[2])%p
        if not delta:return [(-coeff[1]*pow(2*coeff[0],-1,p))%p]
        if pow(delta,(p-1)//2,p)!=1:return []
        if p%4==3:
            r=pow(delta,(p+1)//4,p);s=pow(2*coeff[0],-1,p)
            return [s*(-coeff[1]-r)%p,s*(-coeff[1]+r)%p]
    return [x for x in range(p) if not evalmod(coeff,x,p)]
primes=list(primerange(31,400))
def embeddings(hc,gc,pp):
    try:
        H=[modint(c,pp) for c in hc]
        r1=get_roots(H,pp)
        if not r1:return
        G=[[modint(c,pp) for c in P] for P in gc]
    except ValueError:return
    for av in r1:
        gg=[evalmod(P,av,pp) for P in G]
        for qv in get_roots(gg,pp):
            dv=(1+qv*qv-av*qv)%pp
            if not dv:continue
            i=pow(dv,-1,pp)
            bv=(2+(av*av-4)*i)%pp
            cv=(av+qv*(av*av-4)*i)%pp
            yield av,bv,cv

counts0=Counter()
counts1=Counter()
fallback=[]
worst=[]
GMAX=2
for nn,(h,L) in enumerate(fibres.values()):
    if nn%125==0:print('PROGRESS',nn,counts0,counts1,len(fallback),flush=True)
    Q=q_factors(h,L)
    counts0[len(Q)]+=1
    for g in Q:
        hc,gc=coefs(h),gcoefs(g)
        best=(1000,1000,1000);bestp=None
        for pp in primes:
            for av,bv,cv in embeddings(hc,gc,pp):
                V=geometry_mod(av,bv,cv,pp,True)
                if V is not None and V<best:
                    best=V;bestp=(pp,av,bv,cv)
            if best[0]<=GMAX:break
        counts1[best]+=1
        if best[0]>GMAX:
            fallback.append((h,g,best))
            if len(fallback)<36:print('FALLBACK',h,g,best,bestp,flush=True)
        if best[0]>=3 and best[0]<1000:worst.append((h,g,best,bestp))
print('number of q fibers per h',counts0,'certificates',sorted(counts1.items()),'fallback',len(fallback),flush=True)
print('fallback q degrees',Counter((h.degree(),g.degree(),b0) for h,g,b0 in fallback),flush=True)

assert len(ints)==3393
assert len(fibres)==407 and len(fcache)==1119
assert sum(len(L) for h,L in fibres.values())==4772
assert max(h.degree() for h,L in fibres.values())==8
assert counts0==Counter({4:341,8:31,0:15,2:10,12:6,24:2,10:2})
assert not fallback
cap_summary=Counter()
for (c,shared,unshared),n in counts1.items():cap_summary[c]+=n
print('clique-bound histogram',dict(sorted(cap_summary.items())),flush=True)
assert cap_summary==Counter({1:888,2:884})
