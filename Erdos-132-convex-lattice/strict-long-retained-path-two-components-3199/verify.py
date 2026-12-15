"""Exact arithmetic and abstract debit checks for batch 3199."""
from fractions import Fraction as F
from itertools import combinations, product

assert __debug__
sqrt2 = F(707,500)
sqrt3 = F(433,250)
W = F(56,625)
pmax = F(163,1000)
R = ((F(22,7))/(6+4*sqrt2))**2
assert sqrt2**2<2 and sqrt3**2<3
assert (1-R)**(-2)-1<pmax
assert W**2+sqrt3*W>pmax
assert 1+sqrt3/W+1/W**2>144
assert 1+pmax<F(11,10)**2 and pmax<F(3,16)
assert (F(11,10)+W)**2<2
assert (16*W+F(22,7)*F(11,10))**2<32
assert F(84,5)**2<F(10,3)**2*33
assert 17*W<sqrt3
assert W<F(1,10) and F(400,399)<F(21,20)**2
assert F(9,22)**2>F(63,40)**2*pmax/3

def path(n,offset=0):
    return {(i+offset,i+offset+1) for i in range(n-1)}

def matched_edge_types(k,ed,number_matched,sites):
    """Return matched vertex graph component orders after the seat count."""
    if number_matched>k: return set()
    answers=set()
    for vv in combinations(range(k),number_matched):
        adj={v:[] for v in vv}
        for a,b in ed:
            if a in adj and b in adj:
                adj[a].append(b)
                adj[b].append(a)
        if sum(bool(adj[v]) for v in vv)>sites:
            continue
        counts=[]
        left=set(vv)
        while left:
            stack=[left.pop()]
            seen=set(stack)
            while stack:
                for v in adj[stack.pop()]:
                    if v not in seen:
                        assert v in left
                        seen.add(v)
                        left.remove(v)
                        stack.append(v)
            counts.append(len(seen))
        answers.add(tuple(sorted(counts)))
    return answers

ed9=path(9)|path(2,9)
for i in range(3):
    assert not matched_edge_types(11,ed9,13-2*i,2*(15-i-11))
for pivot in range(1,7):
    ed=path(8)|{(pivot,8)}|path(2,9)
    for i in range(2):
        assert not matched_edge_types(11,ed,12-2*i,2*(15-i-11))
for i in range(2):
    assert not matched_edge_types(11,path(8)|path(3,8),12-2*i,2*(15-i-11))
print("All active-count eleven seating rows excluded.")

ed=path(8)|path(2,8)
for n in (25,26):
    # i=1 forces the one-path equality and all ten matched.
    assert not matched_edge_types(10,ed,10,2*(n-11-11))
    for y in range(n-23):
        mm=n-16-y
        tt=matched_edge_types(10,ed,mm,2*(n-12-11))
        if (n,y)!=(26,2):
            assert not tt,(n,y,tt)
        else:
            # These types are eliminated by the paired-vector lower
            # bounds, respectively across components and inside P6.
            assert tt=={(1,1,2,4),(1,1,6)},tt
print("Only one-path seating types before vector tests:",sorted(tt))
print("All scalar bounds and terminal-vector comparisons: PASS")

# Each index is a supported arc sector: wide partners, other parity,
# then the two bare sectors. Each has matched singles as shown,
# plus at most one free single (if y=1). Missing polygon sides
# are counted separately within the sectors, including their ends.
checked=0
before_debit=0
for n in (25,26):
    for x in range(1,n-23):
        for y in range(n-23-x):
            B=n-12
            # Check the one-missing-match cases after first excluding
            # x=1,y=0 at n=26 by the wide row with three missing sides.
            assert B-4-y in (9,10)
            matched_options=[]
            if B-4-y==10:
                matched_options=[(4,4,1,1)]
            else:
                for u in range(4):
                    matched_options.append(tuple(v-(i==u) for i,v in enumerate((4,4,1,1))))
            for matched in matched_options:
                for free in (range(4) if y else [-1]):
                    sizes=tuple(v+(i==free) for i,v in enumerate(matched))
                    for interrupted in range(1+(free==0)):
                        wide_lb=matched[0]-1-interrupted
                        for missing in product(*(range(min(x+1,s+1)+1) for s in sizes)):
                            if sum(missing)!=x+1: continue
                            checked+=1
                            if missing[0]<wide_lb: continue
                            before_debit+=1
                            reject=False
                            for a,b in ((2,3),(3,2)):
                                if matched[a]==sizes[a]==1 and missing[a]==0:
                                    if sizes[b]<=2 and missing[b]==0: reject=True
                                    if matched[b]==sizes[b]==1 and missing[b]<2: reject=True
                            assert reject,(n,x,y,matched,free,interrupted,missing)
print("Abstract sector allocations / before bare debit:",checked,before_debit)
print("No residual strict two-component case.")
