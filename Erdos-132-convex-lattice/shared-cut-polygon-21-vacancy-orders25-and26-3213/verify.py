#!/usr/bin/env python3
"""Exact original roster, signed budgets and literal vacancy incidence diagnostics."""
from fractions import Fraction as F
from itertools import combinations, permutations, product

assert F(3,8)>F(9,160)
assert F(97,100)*(1-F(97,100)**2)>F(9,160)
assert F(4409,2500)**2>3
assert F(9,2)*F(1,10)/8==F(9,160)
assert all(sum((i-1,20-i))==19 for i in (10,11))
assert [i for i in range(1,21) if max(i-1,20-i)<=10]==[10,11]
print("Exact open-arc / mixed marked-switch scalar gates PASS")

rosters={4:0,5:0,6:0}
budgets={}
for n,h,c,R,beta,u,g,j,w,bs,bl,i in product(
    (25,26),(4,5,6),range(3,10),range(8,17),range(1,4),range(2),
    range(1,4),range(1,6),range(2,5),range(3),range(3),range(2)
):
    s=n-21
    a=21-c
    b=bs+bl
    e=s-j-i
    if e<0 or j>h-1 or c<2*g+1 or a<R+2*h+beta+u-3:
        continue
    if beta==1 and a!=R+2*(h-1)+u:
        continue
    if g+beta+u+b+i+w-2>j-1:
        continue
    rosters[h]+=1
    if h==4:
        assert (j,g,beta,u,b,i,w)==(3,1,1,0,0,0,2)
        old=c+5+3*s
        if old>n:
            assert (n,c,R,j,e,i)==(26,7,8,3,2,0)
            old-=1   # exact equality-cycle exclusion
            key="h4 equality-cycle"
        else:
            key="h4 plain"
        upper=old
    elif h==5 and u:
        assert (R,c) in ((8,4),(9,3))
        assert (j,g,beta,u,b,i,w)==(4,1,1,1,0,0,2)
        outside=max(2*s-r+min(s,3,2*r) for r in range(5)) if s==4 else max(2*s-r+min(s,2*r+2) for r in range(5))
        assert outside==(9 if s==4 else 13)
        upper=c+3+4+2+outside
        key="h5 hidden"
    elif h==5:
        assert b<=1
        upper=c+3+2*beta+2*bs+3*bl+3*s
        if upper>n:
            assert (n,j,e,i,u,beta,b,w)==(26,4,1,0,0,1,1,2)
            outside=max(2*s-r+min(s,2*r+2) for r in range(5))
            assert outside==13
            upper-=3*s-outside
            key="h5 four doubles plus one single"
        else:
            key="h5 plain"
    else:
        assert (a,c,R,beta,u,g)==(18,3,8,1,0,1)
        upper=c+3+2*beta+2*bs+3*bl+3*s
        if upper>n:
            assert (n,j,e,i,b,w)==(26,5,0,0,2,2)
            outside=max(2*s-r+min(4,2*r+1) for r in range(6))
            assert outside==12
            upper-=3*s-outside
            key="h6 five doubles"
        else:
            key="h6 plain"
    assert upper<=n,(key,n,h,c,R,beta,u,g,j,w,bs,bl,i)
    budgets[key]=max(budgets.get(key,-100),upper-n)
assert all(rosters.values())
print("Exhaustive signed roster rows:", sorted(rosters.items()))
print("Largest relative bound by clause:", sorted(budgets.items()))

def topology(h,R,start):
    cells=[(start,1-start)]
    for i in range(1,R-1):
        u=list(cells[-1])
        u[(i-1+start)%2]=i+1
        cells.append(tuple(u))
    for i in range(h-1):
        cells.append((R+2*i,R+2*i+1))
    terminal=[cells[R-2+i] for i in range(h)]
    nxt=terminal[1:]+[(1-start,start)]
    sides=[]
    legs=[]
    for (W,R0),(N,S0) in zip(terminal,nxt):
        sides.append((frozenset((W,N)),frozenset((R0,S0))))
        legs.append((frozenset((W,S0)),frozenset((R0,N))))
    return sides,legs

checked=0
loss_checks=0
for h,R,start in product((4,5,6),(8,9),(0,1)):
    sides,legs=topology(h,R,start)
    for actual_cut in range(h):
        vac=[(actual_cut+k)%h for k in range(1,h)]
        all_legs=[(g,z) for g in vac for z in legs[g]]
        for orientation in product((0,1),repeat=h-1):
            own={g:sides[g][v] for g,v in zip(vac,orientation)}
            opp={g:sides[g][1-v] for g,v in zip(vac,orientation)}
            for U in range(R+2*(h-1)):
                assert sum(U in opp[g] for g in vac)<=2
            possible={}
            for g,k in combinations(vac,2):
                x=own[g]&opp[k]
                y=own[k]&opp[g]
                if not (x and y): continue
                assert len(x)==len(y)==1
                U,=x
                V,=y
                assert U>=R and V>=R and (U-R)//2==(V-R)//2 and U!=V
                assert abs(vac.index(g)-vac.index(k))==1
                P,=opp[g]-{V}
                Q,=opp[k]-{U}
                first,second=(g,frozenset((U,P))),(k,frozenset((V,Q)))
                assert first in all_legs and second in all_legs and first!=second
                possible[g,k]=frozenset((first,second))
            for loss in range(3):
                for missing in combinations(all_legs,loss):
                    possible_good=sum(pred<=set(missing) for pred in possible.values())
                    assert possible_good <= (1 if loss==2 else 0)
                    loss_checks+=1
            checked+=1
print("Literal selected-side and missing-leg diagnostics:", checked, loss_checks)

vertices=range(5)
edges=list(combinations(vertices,2))
cycle_checks=0
for msk in range(1<<len(edges)):
    E={z for i,z in enumerate(edges) if msk>>i&1}
    if len(E)<5 or any(a<3 and b<3 for a,b in E):
        continue
    cycles=set()
    for L in range(3,6):
        for p in permutations(vertices,L):
            if min(p)!=p[0] or p[1]>=p[-1]: continue
            if all(tuple(sorted((p[i],p[(i+1)%L]))) in E for i in range(L)):
                cycles.add(p)
    if any(len(c)%2==0 for c in cycles):
        continue
    assert any(len(c)==3 and {3,4}<=set(c) for c in cycles)
    cycle_checks+=1
print("Five-site equality graphs requiring the double/singles triangle:",cycle_checks)
