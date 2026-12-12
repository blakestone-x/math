from itertools import combinations,product
from sympy.polys.rings import ring
from verify_six_circle_rectangle_seven_chord_reduction import (
    ints,a,sig,bad,curves,same_coord,eq,reflect,squared,F,D,O,
)
from sympy import Poly, Symbol, QQ
from collections import Counter, defaultdict
from fractions import Fraction
S,z=ring('q',QQ)
z0=Symbol('q')
a0=QQ(-5,3)
def specialize(f):return S.from_dict(f.evaluate(a,a0))
cache={}
gg={}
for f,g in ints.values():
    k,j=sig(f),sig(g)
    if k not in cache:cache[k]=specialize(f)
    if j not in cache:cache[j]=specialize(g)
    h=cache[k].gcd(cache[j])
    assert h
    if not h.is_ground:gg[sig(h.monic().sqf_part())]=h.monic().sqf_part()

all_factors={}
for h in gg.values():
    for r,e in h.factor_list()[1]:
        r=r.monic()
        all_factors[sig(r)]=r
guards=[specialize(p) for p in bad]
assert all(guards)
physical=[h for h in all_factors.values() if all(g.rem(h) for g in guards)]
print('minus-five-thirds gcd count',len(gg),'raw total degree',sum(r.degree() for r in all_factors.values()),
      'physical degree',sum(r.degree() for r in physical),flush=True)

assert len(gg)==len(all_factors)==9
assert all(h.degree()==1 for h in all_factors.values())
roots=sorted(-h.get((0,),QQ.zero) for h in physical)
excluded=sorted(-h.get((0,),QQ.zero) for h in all_factors.values() if h not in physical)
reps=sorted({min(q,a0-q) for q in roots})
assert roots==[QQ(-2),QQ(-4,3),QQ(-7,6),QQ(-1,2),QQ(-1,3),QQ(1,3)]
assert excluded==[QQ(-8,3),QQ(-5,6),QQ.one]
assert reps==[QQ(-2),QQ(-4,3),QQ(-7,6)]
assert all(a0-q in roots for q in roots)
print('physical q ledger roots:',[str(q) for q in roots],flush=True)
print('excluded q ledger roots:',[str(q) for q in excluded],flush=True)
print('ordered q representatives:',[str(q) for q in reps],flush=True)
def exact_generic_cap(f,rows):
    vertices=[]
    for V,n,_,_ in rows:
        for W in (V,reflect(V)):
            for X,L in vertices:
                if same_coord(f,X,W):
                    L.append(n)
                    break
            else:vertices.append((W,[n]))
    one=(F.one,F.one)
    old=[(c,D) for c in O]
    center=(F.zero,F.zero,F.one)
    vertices.append((center,[None] if any(eq(f,one,r) for r in old) else [one]))
    wildcard=[V for V,L in vertices if None in L]
    choices=[one]+[n for V,L in vertices for n in L if n is not None]
    choices += [squared(V,W) for V,W in combinations(wildcard,2)]
    best=0
    for n in choices:
        live=[V for V,L in vertices if None in L or any(eq(f,n,m) for m in L)]
        for k in range(best+1,len(live)+1):
            for U in combinations(live,k):
                if all(any(eq(f,squared(V,W),m) for m in old+[n]) for V,W in combinations(U,2)):
                    best=k;break
    return best
generic_caps={sig(f):(f,exact_generic_cap(f,L)) for f,L in curves.values()}
assert Counter(k for f,k in generic_caps.values())==Counter({1:111,2:1})
assert [f for f,k in generic_caps.values() if k==2]==[a-1]
print('only generic cap-two curve: a=1',flush=True)


def exact_geometry(q0):
    H=4-a0*a0;D=1+q0*q0-a0*q0
    assert H>0 and D>0
    # Coordinates (x,y) denote x+i*sqrt(H)*y.
    def mul(v,w):return (v[0]*w[0]-H*v[1]*w[1],v[0]*w[1]+v[1]*w[0])
    def sq(v,w):return (v[0]-w[0])**2+H*(v[1]-w[1])**2
    t=(a0/2,QQ(1,2));u=((2*D-H)/(2*D),(2*q0-a0)/(2*D))
    row=[(t[0],-t[1]),(QQ.one,QQ.zero),t]
    anchors=row+[mul(u,p) for p in row]
    center=(QQ.zero,QQ.zero)
    assert len(set(anchors))==6 and all(sq(v,center)==1 for v in anchors)
    old={sq(v,w) for v,w in combinations(anchors,2)}
    assert len(old)==7 and min(old)>0
    catalogue={}
    # Use all twenty pin triples, not only the generic reflection cover.
    for i,j,k in combinations(range(6),3):
        x,y=anchors[i];v,w=anchors[j];s,t=anchors[k]
        r1,s1=2*(v-x),2*H*(w-y)
        r2,s2=2*(s-x),2*H*(t-y)
        G=r1*s2-r2*s1
        assert G
        P,R,S,T=s2/G,-s1/G,-r2/G,r1/G
        for d,e,f in product(old,repeat=3):
            L,M=d-e,d-f
            p=(P*L+R*M,S*L+T*M)
            if sq(p,center)==1 or sq(p,anchors[i])!=d:continue
            assert [sq(p,anchors[v]) for v in (i,j,k)]==[d,e,f]
            new={sq(p,v) for v in anchors}-old
            if len(new)<=1:catalogue[p]=next(iter(new),None)
    catalogue[center]=None if 1 in old else QQ.one
    wildcard=[P for P,n in catalogue.items() if n is None]
    Ns={QQ.one}|{n for n in catalogue.values() if n is not None}|{sq(P,Q) for P,Q in combinations(wildcard,2)}
    cap=0;maxes=set()
    for n in Ns:
        live=[p for p,m in catalogue.items() if m is None or m==n]
        edges={(p,r) for p,r in combinations(live,2) if sq(p,r) in old|{n}}
        for k in range(max(cap,1),len(live)+1):
            for U in combinations(live,k):
                if not all(e in edges for e in combinations(U,2)):continue
                if k>cap:cap=k;maxes=set()
                maxes.add((frozenset(U),n))
    return cap,catalogue,maxes

outcomes={}
for q0 in reps:
    cap,pts,maxes=exact_geometry(q0)
    outcomes[q0]=cap
    print('q',q0,'cap',cap,'candidates',len(pts),'maximizers',len(maxes),flush=True)
    if q0==QQ(-4,3):
        B=(QQ(-7,15),QQ(-1,5));C=(QQ(4,15),QQ(2,5));E=(QQ(-1,10),QQ(1,10))
        assert pts=={
            (QQ(1),QQ(-1)):QQ(55,9),B:None,C:None,
            (QQ(-6,5),QQ(6,5)):QQ(33,5),E:QQ(44,45),(QQ.zero,QQ.zero):QQ.one,
        }
        assert maxes=={(frozenset((B,C,E)),QQ(44,45))}
assert outcomes=={QQ(-2):1,QQ(-4,3):3,QQ(-7,6):1}
print('complete a=-5/3: unique q-inversion pair can have three, never four',flush=True)
