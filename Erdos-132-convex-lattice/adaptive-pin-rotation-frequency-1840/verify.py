"""Exact finite diagnostics for frame-frequency arguments, Python 3.9+."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product, combinations

totals=Counter()


def rot(p,r):
    x,y=p
    return ((x,y),(-y,x),(-x,-y),(y,-x))[r%4]


def sub(p,q):
    return p[0]-q[0],p[1]-q[1]


def add(p,q):
    return p[0]+q[0],p[1]+q[1]


def sq(p,q):
    x,y=sub(p,q)
    return x*x+y*y


def h(i,p):
    return add(rot(p,i[0]),i[1])


def inv(i,p):
    return rot(sub(p,i[1]),-i[0])


def pencils(frames):
    out=defaultdict(set)
    for i,j in combinations(frames,2):
        r=(i[0]-j[0])%4
        if not r:
            continue
        t=h(i,inv(j,(0,0)))
        w=tuple(F(x,4 if r==2 else 2) for x in sub(t,rot(t,-r)))
        v=inv(i,w)
        assert inv(j,w)==v
        out[v,w].update((i,j))
    for (v,w),S in out.items():
        assert S=={i for i in frames if h(i,v)==w}
    return out


def check_bins(P,D,u):
    classes=defaultdict(list)
    for i in D:
        classes[h(i,u)].append(i)
    bins=defaultdict(list)
    for z,B in classes.items():
        bins[len(B).bit_length()-1]+=B
    for b,indices in bins.items():
        mass=sum(len(D[i]) for i in indices)
        family={i:D[i] for i in indices if 2*len(D[i])*len(indices)>=mass}
        assert 2*sum(map(len,family.values()))>=mass
        assert len(set(h(i,u) for i in family))*2**b<=len(indices)
        assert max(Counter(h(i,u) for i in family).values())<2**(b+1)
        S={inv(i,y) for i in family for y in D[i]}
        assert u not in S and S<=P
        # Only the four quarter rotations can arise here.
        rs=[sum(add(u,rot(sub(x,u),t)) in S for x in S) for t in range(4)]
        count=Counter()
        overlaps=0
        for i,j in product(family,repeat=2):
            if h(i,u)!=h(j,u):
                continue
            t=(i[0]-j[0])%4
            count[t]+=1
            common=family[i]&family[j]
            overlaps+=len(common)
            assert len(common)<=rs[t]
        assert max(count.values())<=len(family)
        assert sum(count.values())<=len(family)*2**(b+1)
        assert overlaps**2<=len(family)**2*2**(b+1)*sum(x*x for x in rs)
        totals['bin trims']+=1
        totals['nontrivial size trims']+=len(indices)-len(family)
        totals['equal-center overlaps']+=overlaps


def trial(P,frames,T,G):
    core={p for p in P if (p[0]+3*p[1])%7}
    D={i:{h(i,p) for p in core if (i[0]+2*p[0]+p[1])%5} for i in frames}
    allp=pencils(frames)
    occ={v:Counter(sq(v,p) for p in P if p!=v) for v,w in allp}
    for threshold in sorted(set((T,G))):
        frozen={k:S for k,S in allp.items() if len(S)>threshold}
        rows=defaultdict(set)
        for k,S in frozen.items():
            for i in S:
                rows[i].add(k)
        I=sum(map(len,rows.values()))
        f=len(frames)
        assert I*I<=f*sum(len(v)**2 for v in rows.values())
        assert sum(len(v)**2 for v in rows.values())<=I+len(frozen)**2
        if 2*f<=threshold**2:
            assert I<=2*f
        assigned=defaultdict(set)
        allowed=defaultdict(list)
        cost=bound=marked=0
        for i in frames:
            remove=set()
            for v,w in rows[i]:
                dense={p for p in P if p!=v and occ[v][sq(v,p)]>G}
                remove.add(w)
                remove.update(h(i,p) for p in dense)
                bound+=1+len(dense)
            cost+=len(remove&D[i])
            for y in D[i]-remove:
                x=inv(i,y)
                assert x in core
                wins=[k for k in sorted(rows[i]) if occ[k[0]][sq(k[0],x)]>threshold]
                if wins:
                    v,w=wins[0]
                    level=occ[v][sq(v,x)]
                    assert threshold<level<=G and x!=v
                    assigned[level.bit_length()-1,i,v,w].add(x)
                    marked+=1
                    totals['multiply witnessed']+=int(len(wins)>1)
                else:
                    allowed[y].append(i)
        assert cost<=bound and marked==sum(map(len,assigned.values()))
        totals['pruned incidences']+=cost
        totals['assigned marked incidences']+=marked
        for y,Iy in allowed.items():
            for (v,w),S in allp.items():
                chosen=S.intersection(Iy)
                assert len(chosen)<=threshold
                if chosen and len(S)>threshold:
                    xy={inv(i,y) for i in chosen}
                    assert y!=w and len(xy)==len(chosen)
                    assert xy<=core and all(sq(v,p)==sq(w,y) for p in xy)
                    assert occ[v][sq(w,y)]<=threshold
                    totals['pin classes']+=1
        for level in set(k[0] for k in assigned):
            W={(i,v,w):S for (b,i,v,w),S in assigned.items() if b==level}
            M=sum(map(len,W.values()))
            best=max(W,key=lambda k:sum(len(V&W[k]) for V in W.values()))
            S=W[best]
            out=defaultdict(set)
            mass=0
            for (i,v,w),V in W.items():
                out[i].update(h(i,x) for x in V&S)
                mass+=len(V&S)
            assert mass*len(W)*len(P)>=M*M
            assert mass==sum(map(len,out.values()))
            check_bins(P,{k:v for k,v in out.items() if v},best[1])
            totals['marked projections']+=1


def powers():
    # Parameter-independent algebra for the intermediate stage.
    # When crossing fails to contradict, either c<=U or c+2*tau<=1+3U.
    for j,k,l in product(range(7,13),range(1,5),range(6,12)):
        L,E,tau=F(j,20),F(k,40),F(l,20)
        for F0 in (L-F(1,20),L,L+F(1,20)):
            if F0>=L and 2*L+2*tau-F0<=1+2*E:
                continue
            for i in range(6):
                U=E/2**i
                a=L+2*U
                for c in (U,min(a,1+3*U-2*tau)):
                    if c<0:
                        continue
                    a1=a-U
                    c1=min(c,a1)
                    assert a1==L+2*(U/2)
                    assert c1+F0<2*(a1-U/2)
                    b=c+1-tau
                    surplus=2*(a-c)+c-(2*a+1-U)
                    assert [3*surplus+2*(1+b),surplus+1,surplus+b]==[
                        1+3*U-c-2*tau,U-c,U-tau]
                    totals['intermediate checks']+=1


def main():
    assert __debug__
    P=set(product(range(-3,4),repeat=2))
    F1=list(product(range(4),[(0,0),(1,0),(0,1)]))
    for frames in (F1,F1[:1]+F1[3:5]+F1[6:8]+F1[9:11],
                   [(i,(0,0)) for i in range(4)]):
        for T,G in ((1,4),(2,4),(3,8),(2,10)):
            trial(P,frames,T,G)
            trial({p for p in P if (2*p[0]+p[1])%3},frames,T,G)
    powers()
    for key in sorted(totals):
        print(key,totals[key])
    assert min(totals.values())>0 and totals["pin classes"]>0


if __name__=='__main__':
    main()
