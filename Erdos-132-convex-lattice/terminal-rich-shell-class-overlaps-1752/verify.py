"""Exact checks for terminal inverse classes. Standard library, Python 3.9+."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product, permutations

totals = Counter()


def ledger():
    # One feasible parameter tuple; all exponents calculated before rounding.
    A,E,T,G = F(83,125),F(73,700),F(91,200),F(4957,10000)
    beta,eps = F(1,30),F(1,50000)
    assert F(4,9)<T<F(1,2) and G>=T and E>=0
    assert T+2*E < A < 2*T
    assert A-E>max(1-T,G)
    S=A+T-1
    assert S>0 and 4-9*T+33*eps<0
    assert 11*(E-T)+4+33*eps<4*S/3
    a,u=A,E
    for l in range(1,5):
        a,u=a-u,u/2
        assert a==A-2*E+2*u
        assert 2*u+T-a==T-A+2*E<0
    assert 2*u<beta/2
    print("pin differences",2*u+T-a,2*u-beta/2)
    X=1-2*T
    for tau in (T,G,F(1,2)):
        x=max(0,1-2*tau)
        assert x<=X
        if T<=tau<=G:
            assert x+tau+E-A<0
            assert 4-2*x-9*tau+33*eps<0
    R=2*A-T-2*S/3
    for c in (T,A):
        assert c+4*(A-c)/3+2*X/3<=R
        assert A+X<=R
    W=2*A+1-T
    L=2*A+1-E
    powers=((2+2*W+R)/3, (6+9*W+2*R)/11+3*eps,1+R,W)
    diff=tuple(p-L for p in powers)
    assert diff==(E+F(1,3)-T-2*S/9,E+F(4,11)-T-4*S/33+3*eps,E-T-2*S/3,E-T)
    assert diff[0]<diff[1] and max(diff)<0
    print("opposite-center differences",*diff)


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


def motion_trial(P,frames):
    f,m=len(frames),len(P)
    D={i:{h(i,p) for p in P} for i in frames}
    L=max(Counter(sub(x,y) for x,y in permutations(P,2)).values())
    integral=0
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
            val=sum(h(i,p) in D[k] for i in frames)
            integral+=val*val
    union=len(set.union(*D.values()))
    assert integral*union**2>=m**3*f**3
    totals['rectangular count']+=integral


def shell_trial(P,frames,centers,B0,unique):
    # Finite row geometry, without imposing the asymptotic density premise.
    classes=defaultdict(list)
    for i,v in product(frames,centers):
        classes[h(i,v),v].append(i)
    occ={v:Counter(sq(p,v) for p in P if p!=v) for v in centers}
    radii={v:{r for r,t in occ[v].items() if B0<=t<2*B0} for v in centers}
    rows=defaultdict(set)
    for i in frames:
        for p in sorted(P):
            choices=[v for v in centers if sq(p,v) in radii[v] and len(classes[h(i,v),v])>=2]
            if unique and choices:
                choices=[choices[(p[0]+2*p[1]+i[0])%len(choices)]]
            for v in choices:
                rows[i,h(i,v),v].add(h(i,p))
    assert rows
    labels=set((w,v) for i,w,v in rows)
    q=len(set(v for w,v in labels))
    k=len(labels)
    C=max(len(classes[t]) for t in labels)
    common=Counter((w,y) for (i,w,v),Y in rows.items() for y in Y)
    mass=sum(map(len,rows.values()))
    same=opposite=0
    circles=Counter()
    pair_lifts=defaultdict(set)
    for (i,w,v),(j,W,V) in product(rows,repeat=2):
        Z=rows[i,w,v]&rows[j,W,V]
        if w==W:
            same+=len(Z)
            if v!=V:
                totals['same normalized center, distinct true centers']+=len(Z)
            continue
        opposite+=len(Z)
        b=inv(i,W)
        assert b!=v and sq(v,b)==sq(w,W)
        pair_lifts[b,w,v,W,V].add(i)
        if i==j:
            totals['repeated-frame different-center overlaps']+=len(Z)
        for r in radii[V]:
            circles[b,r]+=1
        for y in Z:
            p=inv(i,y)
            assert p in P and sq(p,b) in radii[V]
    assert same==sum(x*x for x in common.values())<=2*B0*q*mass
    assert max(map(len,pair_lifts.values()))<=1
    I=sum(w*sum(sq(p,b)==r for p in P) for (b,r),w in circles.items())
    assert I>=opposite
    for b in {b for b,r in circles}:
        matches=sum(v!=b and sq(b,v)==sq(w,W) for (w,v),(W,V) in product(labels,repeat=2))
        raw=sum(len(value) for (b0,w,v,W,V),value in pair_lifts.items() if b0==b)
        assert raw<=matches
        for (b0,r),weight in circles.items():
            if b==b0:
                assert weight<=C*raw
                totals['circle weights checked']+=1
    totals['row memberships']+=len(rows)
    totals['label sets']+=k
    totals['ordered row pairs']+=len(rows)**2
    totals['coincident-center overlaps']+=same
    totals['different-center overlaps']+=opposite


def main():
    assert __debug__
    ledger()
    grid=set(product(range(-2,3),repeat=2))
    shifts=list(product(range(-1,2),repeat=2))
    frames=list(product(range(4),shifts))
    motion_trial(grid,frames[:2]+frames[8:12]+frames[18:21]+frames[-2:])
    for P in [grid,grid-{(0,0),(1,-2),(-2,2),(0,2)}]:
        for B0 in (1,2,4):
            for unique in (True,False):
                shell_trial(P,frames,shifts,B0,unique)
    for key,value in sorted(totals.items()):
        print(key,value)
    assert totals['same normalized center, distinct true centers']>0
    assert totals['repeated-frame different-center overlaps']>0


if __name__=='__main__':
    main()
