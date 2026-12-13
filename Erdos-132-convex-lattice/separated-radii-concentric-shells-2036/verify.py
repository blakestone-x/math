"""Exact diagnostics for the separated-radii proof. Python 3.10+, no packages.
The finite fixtures are independent of the analytic argument.
"""
from itertools import combinations, product
from fractions import Fraction as F

def constants():
    assert F(26,15)**2>3 and 2-F(26,15)>F(22,7)/12
    assert 12**2<7**2*3
    assert 2*60+16*15==360 and 8*15==120
    assert (4*(1-F(1,3)**2/4) > 1)  # strict two-neighbor chord increase
    print('constant comparisons: PASS')

def sep(x,y,m):
    d=(x-y)%m
    return min(d,m-d)

def arcs():
    # Integer half-degrees. Test every endpoint choice and each compatible
    # third position against the claimed intervals and optional extras.
    f=2
    n=360*f
    def cap(P):
        # Max number with adjacent differences > 15 degrees on a line.
        y=-n
        size=0
        for x in sorted(P):
            if x-y>15*f:
                y=x
                size+=1
        return size
    configs=positions=cross=0
    for beta in range(120*f+1,180*f+1):
        def ok(x,y):
            d=sep(x,y,n)
            return 15*f<d<120*f or d==beta
        allowed={x for x in range(n) if ok(x,0) and ok(x,beta)}
        p,q=2*beta%n,(-beta)%n
        C={x for x in allowed if beta-120*f<x<120*f}
        E={x for x in allowed if 240*f<x<beta+120*f}
        assert allowed-{p,q} == C|E and not C&E
        positions+=len(allowed)
        assert cap(E)<=4
        for x in C:
            assert all(sep(x,y,n)>120*f for y in E)
            assert sum(ok(x,y) for y in E)<=2
            cross+=len(E)
        for y in E:
            assert sum(ok(x,y) for x in C)<=2
        if p in allowed:
            C1={x for x in C if ok(p,x)}
            assert all(x==3*beta-n or x<2*beta-240*f for x in C1)
            assert cap(C1)<=5
            assert {(beta-x)%n for x in C1}=={x for x in C if ok(q,x)}
            configs+=1
            if q in allowed and ok(p,q):
                assert beta<160*f
                assert cap([x for x in C1 if ok(q,x)])<=4
                configs+=1
    print('arc positions, cross choices, extra patterns:',positions,cross,configs)

def budgets():
    # Direct simultaneous integer inequalities, before any periodicity argument.
    possibilities=set()
    for a,b,e in product(range(1,9),range(10,201),[0,1]):
        n=a+b+e
        if n<19: continue
        S=2*((n-1)//2)-1
        for k in range(2,b+1):
            if (2*k-1)*b>k*S: continue
            for R in range((b+k-1)//k,b-k+2):
                if k==2 and 3*R>S: continue  # cross fiber size >= max(b1,b2)
                for b1 in range(1,R+1):
                    if max(R+2*(b-b1),R+2*(k-1)*b1)<=S:
                        possibilities.add((a,b,e,k,R))
    assert possibilities=={(8,b,1,2,b//2) for b in (10,12,14)}
    print('integer candidates (a,b,center,k,R):',sorted(possibilities))

def diff(U,V,M):
    return {(u-v)%M for u in U for v in V}

def periodic():
    # Two projected levels of a product of Z with a finite angular group.
    masks=survive=0
    for r in range(5,8):
        for m in set(range(r,11))|{2*r}:
            if m<=10:
                members=list(combinations(range(m),r))
            else:
                members={tuple(range(r))}
                for j in (0,1):
                    H=set(range(j,m,2))
                    members.add(tuple(sorted(H)))
                    for u,v in product(H,set(range(m))-H):
                        members.add(tuple(sorted((H-{u})|{v})))
            selfdiff={U:diff(U,U,m) for U in members}
            for U,V in product(members,repeat=2):
                masks+=1
                G=selfdiff[U]|selfdiff[V]
                cross=diff(V,U,m)
                if len(G)+2*len(cross)>3*r+2: continue
                survive+=1
                assert len(cross)==len(G)==r
                assert diff(G,G,m)==G
                assert all(diff(W,[W[0]],m)==G for W in (U,V))
    print('two-fiber masks; passing the 3r+2 test:',masks,survive)

def outer():
    checks=0
    for r in range(5,8):
        m=12*r
        G=set(range(0,m,12))
        for offset in range(1,12):
            J=set(range(offset,m,12))
            for U in combinations(sorted(G|J),8):
                checks+=1
                D=diff(U,U,m)
                assert G<=D and J<=D
                first={sep(x,0,m) for x in G if 3*sep(x,0,m)>m}
                other={sep(x,0,m) for x in J if 3*sep(x,0,m)>m}
                assert first and other and not first&other
    print('outer eight-point masks with two long angles:',checks)

constants()
arcs()
budgets()
periodic()
outer()
print('PASS')
