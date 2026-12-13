"""Rational power checks and finite projected-row tests. Python 3.9+."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product

totals=Counter()


def powers(A,E,T,G):
    L=A-2*E
    B=A-T
    assert 0<A<1 and T>A/2 and T<L and G<A-E
    assert 3*T>1+2*E and 11*T>4+4*E and B<L
    eps=(11*T-4-4*E)/100
    # Low multiplicity: take enough pins before using the normalized union.
    U=E
    while 2*U+33*eps>=11*T-4-4*E:
        U/=2
    for tau in (T,G):
        for a in (L+2*U,A):
            W=a+1-tau
            target=1+a
            p=1+U
            raw=[2*p+2*W+B-3*target,6*p+9*W+2*B+33*eps-11*target,
                 p+B-target,W-target]
            upper=[1+2*E-3*T,4+2*U+4*E-11*T+33*eps,B-L-U,-tau]
            assert all(x<=y<0 for x,y in zip(raw,upper))
            totals['direct rational ledgers']+=1
    # Few centers: test the change of pin depth at every nearby dyadic boundary.
    tests={T,G}
    if E:
        tests.add(L)
    for j in range(12):
        for factor in (F(1023,1024),F(1),F(1025,1024)):
            tests.add(T+factor*E/2**j)
    for tau in sorted(t for t in tests if T<=t<=G):
        if not E:
            l=0
        elif tau<L:
            l=2
        else:
            l=0
            while E/2**l>2*(tau-T):
                l+=1
        U=E/2**l
        assert tau<L+U and 7*U-9*(tau-T)<=5*E/2
        totals['adaptive depths sampled']+=1
        totals['largest depth']=max(totals['largest depth'],l)
        for a in (L+2*U,A):
            for c in (a-B,a):
                assert tau<a-U and c>=0
                W=2*a+1-tau
                R=c+4*(a-c)/3
                target=2*a+1-U
                raw=[2+2*W+R-3*target,6+9*W+2*R+33*eps-11*target,
                     1+R-target,W-target]
                upper=[1+5*E/3-3*T,4+23*E/6-11*T+33*eps,-L-U+B/3,E-T]
                assert all(x<=y<0 for x,y in zip(raw,upper))
                totals['opposite rational ledgers']+=1


def power_tests():
    for a in [41,50,57,60,66,75,91,99]:
        A=F(a,100)
        for factor in [0,F(1,2),F(9,10),F(9999,10000)]:
            E=factor*min((3*A-1)/8,(11*A-4)/26)
            L=A-2*E
            lo=max(A/2,(1+2*E)/3,(4+4*E)/11)
            assert lo<L
            for x in [F(1,2),F(9,10),F(9999,10000)]:
                T=lo+x*(L-lo)
                G=L+19*E/20 if E else (T+L)/2
                powers(A,E,T,G)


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


def geometry(P,frames,centers,H,prefer):
    classes=defaultdict(list)
    for i,v in product(frames,centers):
        classes[h(i,v),v].append(i)
    occ={v:Counter(sq(p,v) for p in P if p!=v) for v in centers}
    radii={v:{r for r,t in occ[v].items() if H<=t<2*H} for v in centers}
    rows=defaultdict(set)
    for i in frames:
        for p in sorted(P):
            V=[v for v in centers if len(classes[h(i,v),v])>=2 and sq(p,v) in radii[v]]
            if not V:
                continue
            if prefer in V:
                v=prefer
            else:
                v=V[(i[0]+2*p[0]+p[1])%len(V)]
            rows[i,h(i,v),v].add(p)
    assert rows
    mass=sum(map(len,rows.values()))
    counts=Counter(p for C in rows.values() for p in C)
    score={r:sum(counts[p] for p in C) for r,C in rows.items()}
    assert sum(score.values())*len(P)>=mass**2
    reference=max(rows,key=score.get)
    assert score[reference]*len(rows)*len(P)>=mass**2
    u=reference[2]
    k=len(set((w,v) for i,w,v in rows))
    branches=[defaultdict(set),defaultdict(set)]
    for (i,w,v),C in rows.items():
        Y={h(i,p) for p in C&rows[reference]}
        if not Y:
            continue
        D=branches[v==u][i]
        assert not D&Y
        if D:
            totals['repeated-index merges']+=1
        D.update(Y)
    assert sum(len(Y) for D in branches for Y in D.values())==score[reference]
    for same,D in enumerate(branches):
        if not D:
            continue
        totals['projected branches']+=1
        Z=Counter(h(i,u) for i in D)
        if not same:
            assert max(Z.values())<=k
            totals['low multiplicity images']+=len(D)
        else:
            assert len(Z)<=k
            totals['few-center images']+=len(D)
        for i,Y in D.items():
            assert all(sq(y,h(i,u)) in radii[u] for y in Y)
        # Count same and opposite centers even on the branch not requiring them.
        same_overlap=opp_overlap=0
        lifts=defaultdict(set)
        weights=Counter()
        for i,j in product(D,repeat=2):
            z,zz=h(i,u),h(j,u)
            Pij=D[i]&D[j]
            if z==zz:
                same_overlap+=len(Pij)
                continue
            b=inv(i,zz)
            assert b!=u and sq(z,zz)==sq(b,u)
            lifts[b,z,zz].add(i)
            weights[b]+=1
            opp_overlap+=len(Pij)
            assert all(inv(i,y) in P and sq(inv(i,y),b) in radii[u] for y in Pij)
        assert same_overlap<=2*H*sum(map(len,D.values()))
        assert all(len(S)==1 for S in lifts.values())
        for b,mult in weights.items():
            valid=sum(sq(b,u)==sq(z,zz) for z,zz in product(Z,repeat=2))
            assert mult<=valid*max(Z.values())
            totals['opposite weight checks']+=1
        totals['equal-center overlaps']+=same_overlap
        totals['opposite-center overlaps']+=opp_overlap


def main():
    assert __debug__
    power_tests()
    P=set(product(range(-2,3),repeat=2))
    V=list(product(range(-1,2),repeat=2))
    frames=list(product(range(4),V))
    for H in [1,2,4]:
        for prefer in [None,(0,0),(1,1)]:
            for grid in [P,P-{(0,0),(-1,-1),(1,2)}]:
                geometry(grid,frames,V,H,prefer)
    for key,value in sorted(totals.items()):
        print(key,value)
    assert totals['repeated-index merges']>0
    assert min(totals['low multiplicity images'],totals['few-center images'])>0


if __name__=='__main__':
    main()
