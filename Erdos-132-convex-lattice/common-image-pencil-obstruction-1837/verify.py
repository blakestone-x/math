"""Common-image pencils and pulled-back shell circles. Exact tests."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product, permutations, combinations

totals = Counter()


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


def motion_trial(P,frames,thin):
    f,m=len(frames),len(P)
    D={i:{h(i,p) for p in P} for i in frames}
    if thin:
        D={i:{y for y in Y if (y[0]+2*y[1]+i[0])%3} for i,Y in D.items()}
    L=max(Counter(sub(x,y) for x,y in permutations(P,2)).values())
    integral=0
    pencils=defaultdict(set)
    for i,j in permutations(frames,2):
        r=(i[0]-j[0])%4
        Fk={k:{p for p in P if inv(k,h(i,inv(j,h(k,p)))) in P} for k in frames}
        if r==0:
            assert all(len(Fk[k])<=L for k in frames)
            totals['nontrivial translations']+=1
            continue
        # (I-R) w = t, with t the translation of i after inverse j.
        t=h(i,inv(j,(0,0)))
        det=4 if r==2 else 2
        w=tuple(F(x,det) for x in sub(t,rot(t,-r)))
        assert h(i,inv(j,w))==w
        v={k:inv(k,w) for k in frames}
        assert v[i]==v[j]
        pencils[v[i],w].update((i,j))
        cap=max(Counter(v.values()).values())
        Z=sum(map(len,Fk.values()))
        common=0
        for k,l in product(frames,repeat=2):
            overlap=len(Fk[k]&Fk[l])
            if v[k]!=v[l]:
                assert overlap<=L
            common+=overlap
        assert Z*Z<=m*common<=m*(cap*Z+f*f*L)
        totals['target intersections']+=f*f
        totals['nonidentity rotations']+=1
    for p in P:
        for k in frames:
            hits=[i for i in frames if h(i,p) in D[k] and h(i,p) in D[i]]
            val=len(hits)
            for i,j in product(hits,repeat=2):
                y=inv(k,h(j,p))
                assert y in P and inv(k,h(i,inv(j,h(k,y))))==inv(k,h(i,p)) in P
                totals['triple conjugations']+=1
            integral+=val*val
    union=len(set.union(*D.values()))
    mass=sum(map(len,D.values()))
    assert integral*f*m*union**2>=mass**4
    B=max([1]+[len(S) for S in pencils.values()])
    assert max(0,integral-2*f*f*m*B)**2<=f**6*m*L
    for (v,w),S in pencils.items():
        assert S=={i for i in frames if h(i,v)==w}
        assert len(S)<=B
    totals['inverse pencils']+=len(pencils)
    totals['rectangular count']+=integral
    return pencils


def incidence(P,centers,v,d,radii):
    assert d>0 and len(centers)==len(set(centers))
    assert all(sq(v,b)==d for b in centers)
    inc=0
    codes=Counter()
    for b,r in product(centers,radii):
        assert r>0
        sites=sorted(p for p in P if sq(p,b)==r)
        inc+=len(sites)
        codes.update(combinations(sites,2))
    assert max(codes.values(),default=0)<=2
    totals['two-circle ties']+=sum(c==2 for c in codes.values())
    totals['circles']+=len(centers)*len(radii)
    return inc


def geometry(P,frames,pencils):
    for u in [(0,0),(1,0),(0,1),(-1,0),(F(1,2),F(1,2)),(2,3)]:
        radii={sq(x,u) for x in P if x!=u}
        D={i:{h(i,x) for x in P if x!=u} for i in frames}
        classes=defaultdict(list)
        for i in frames:
            classes[h(i,u)].append(i)
        for (v,w),S in pencils.items():
            if v==u:
                assert S==set(classes[w])
                totals['shell-center pencils']+=1
                continue
            # An off-center pencil yields DISTINCT opposite centers,
            # including j=i in the test below (overcount harmless).
            assert len({h(i,u) for i in S})==len(S)
            i=min(S)
            centers=[inv(i,h(j,u)) for j in S]
            cap=incidence(P,centers,v,sq(u,v),radii)
            assert sum(len(D[i]&D[j]) for j in S)<=cap
            totals['off-center pencils']+=1
        for z,w in permutations(classes,2):
            A,B=classes[z],classes[w]
            centers=[inv(i,w) for i in A]
            cap=incidence(P,centers,u,sq(z,w),radii)
            mass=sum(len(D[i]&D[j]) for i,j in product(A,B))
            assert mass<=len(B)*cap
            totals['ordered class pairs']+=1
            totals['unequal sizes']+=int(len(A)!=len(B))


def ledger():
    for i,j in product(range(1,42),range(1,17)):
        U=F(i,1000)
        a=F(1,3)+F(j,100)
        tau=F(1,3)+F(i,200)
        if a+2*tau<=1+6*U or a<=4*U:
            continue
        d=min(a-4*U,a+2*tau-1-6*U)/4
        assert d>0
        c=a-3*U-2*d
        small=a-U-d
        assert small>3*U and small+2*tau>1+5*U
        assert small-2*U>c
        for h0 in (small-2*U,a):
            b=h0+1-tau
            goal=2*h0+1-U
            tests=[3*(h0-goal)+2*(1+b),h0+1-goal,h0+b-goal]
            assert tests==[1+3*U-h0-2*tau,U-h0,U-tau]
            assert max(tests)<0
        for j0 in (c,a):
            rows=[1+3*U-j0-2*tau,U-j0,U-tau]
            assert max(rows)<0
        totals['rational margins']+=1


def main():
    assert __debug__
    grid=set(product(range(-2,3),repeat=2))
    shifts=list(product(range(-1,2),repeat=2))
    frames=list(product(range(4),shifts))
    F0=frames[:2]+frames[8:12]+frames[18:21]+frames[-2:]
    for P in [grid,grid-{(0,0),(1,-2),(-2,2),(0,2)}]:
        for thin in (False,True):
            pencils=motion_trial(P,F0,thin)
        geometry(P,F0,pencils)
    ledger()
    for key,value in sorted(totals.items()):
        print(key,value)
    assert min(totals.values())>0


if __name__=='__main__':
    main()
