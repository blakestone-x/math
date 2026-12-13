"""Independent fixed-center incidence accounting with rational rotations.
Coordinates are relative to an off-site common center. Inputs use units
1/D and outputs units 1/D^2; no floating comparisons. Python 3.9+."""
from collections import Counter, defaultdict
from itertools import product, combinations

if not __debug__:
    raise RuntimeError("enable assertions")

D=5*13*17
ks=[(3,4,5),(4,3,5),(-5,12,13),(12,-5,13),(8,15,17),(-8,15,17),(5,12,13)]
rots=[(D*a//q,D*b//q) for a,b,q in ks]
assert len(set(rots))==7 and all(a*a+b*b==D**2 for a,b in rots)

def sq(v):
    return v[0]**2+v[1]**2

def sub(v,w):
    return v[0]-w[0],v[1]-w[1]

def pull(y,i):
    z,t=i
    x,y=sub(y,z)
    a,b=rots[t]
    return a*x+b*y,-b*x+a*y

def image(p,i):
    (x,y),t=i
    a,b=rots[t]
    return D*D*x+a*p[0]-b*p[1],D*D*y+b*p[0]+a*p[1]

def run(centers,H,cut):
    frames=[(z,t) for z in centers for t in range(4+(z[0]+2*z[1])%4)]
    sites={pull(x,i) for x in product(range(-4,5),range(-3,5)) for i in frames}
    sites.discard((0,0))
    counts=Counter(map(sq,sites))
    radii={q for q,v in counts.items() if H<=v<2*H}
    assert radii and H*len(radii)<=len(sites)
    level={p for p in sites if sq(p) in radii}
    draw={i:{image(p,i):p for p in level if (sum(p)+i[1])%11} for i in frames}
    tally=Counter()
    same=Counter()
    pairs=Counter()
    for i,points in draw.items():
        for y in points:
            tally[y]+=1
            same[i[0],y]+=1
    assert max(same.values()) < 2*H and max(same.values()) <= 7
    overlap=sum(x*x for x in tally.values())
    diag=sum(x*x for x in same.values())
    for z,w in product(centers,repeat=2):
        if z!=w:
            pairs[sq(sub(z,w))]+=1
    rich={q for q,v in pairs.items() if v>cut}
    assert sum(pairs[q] for q in rich)*cut<=sum(v*v for v in pairs.values())
    wk=Counter()
    opposite=removed=0
    for i,j in product(frames, repeat=2):
        if i[0]==j[0]:
            continue
        t=sq(sub(i[0],j[0]))
        b=pull(j[0],i)
        assert sq(b)==D*D*t
        shared=draw[i].keys() & draw[j].keys()
        if t in rich:
            removed+=len(shared)
            continue
        opposite+=len(shared)
        wk[b]+=1
        for p in shared:
            assert sq(sub(draw[i][p],b))==sq(draw[j][p]) in radii
    assert diag+removed+opposite==overlap
    assert removed<=sum(pairs[q] for q in rich)*49*len(sites)
    assert max(wk.values(),default=0)<=cut*7
    assert sum(wk.values())*len(radii)<=len(frames)**2*len(sites)//H
    expanded=0
    two=defaultdict(Counter)
    for b,mult in wk.items():
        curves=defaultdict(list)
        for p in sites:
            r=sq(sub(p,b))
            if r in radii:
                curves[r].append(p)
                expanded+=mult
        # Group all pulled centers of a given length across the different
        # ordered center pairs. This is stronger than checking one pair.
        graph=two[sq(b)]
        for points in curves.values():
            graph.update(combinations(sorted(points),2))
    assert opposite<=expanded
    assert all(max(g.values(),default=0)<=2 for g in two.values())
    ties=sum(sum(c==2 for c in g.values()) for g in two.values())
    for z,w in product(centers,repeat=2):
        if z==w:
            continue
        lhs=[pull(w,i) for i in frames if i[0]==z]
        assert len(set(lhs))==len(lhs)
        assert all(sq(b)==D*D*sq(sub(z,w)) for b in lhs)
    print(len(centers),H,cut,len(sites),len(level),len(frames),diag,removed,opposite,expanded,ties)
    return removed,opposite,ties

centers=list(product(range(4),range(3)))
print("Z H cut sites level frames same removed retained bound double")
total=[0,0,0]
for H in (8,16,32):
    for cut in (12,24):
        res=run(centers,H,cut)
        total=[x+y for x,y in zip(total,res)]
assert min(total)>0
run([(0,0)],8,1)
print("PASS",total)
