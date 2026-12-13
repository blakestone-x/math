"""Independent order, integer ledger and cyclic graph checks for 2310."""
from itertools import permutations,combinations
from fractions import Fraction as F
from collections import Counter
assert __debug__
def meet(p,q):
    if set(p)&set(q):return True
    a,b=sorted(p);x,y=q
    return (a<x<b)!=(a<y<b)
D=[(x,x+1) for x in (1,2,3,4,5,7,8)]
orders=placements=0
for t in permutations(range(2,10)):
    A=(1,)+t
    edges=[(2*A.index(v),2*A.index(w)) for v,w in D]
    if not all(meet(u,v) for u,v in combinations(edges,2)):continue
    orders+=1
    # Either direction, but the two junction runs have to agree.
    good=0
    for sign in (-1,1):
        good+=all((A.index(j+2)-A.index(j))%9==sign%9 for j in range(1,5))
    assert good==1
    for i,j in combinations(range(1,18,2),2):
        if all(meet((i,j),e) for e in edges):
            placements+=1
            # A diameter crosses the cut; sibling spans and long two-step
            # chords are disjoint from the cut. Both sides keep the long blocks.
            assert all(not meet((i,j),(2*A.index(a),2*A.index(a+2))) for a in (1,2,3,4,7))
            M=[]
            for p in combinations(range(1,10),2):
                if p in D:continue
                l=tuple(2*A.index(v) for v in p)
                if not meet((i,j),l):continue
                for d in D:
                    if meet(l,tuple(2*A.index(v) for v in d)):continue
                    w,x,y,z=sorted(p+d,key=A.index)
                    if tuple(sorted((w,y))) not in D or tuple(sorted((x,z))) not in D:break
                else:M.append(p)
            assert len(M)==5 and {(1,4),(2,5),(3,6)}<=set(M)
print('anchored orders, cut choices',orders,placements)
# Unroll the unit count rather than substituting its extremal value.
rows=set()
for i in range(11):
    b=10-i
    for r in (1,2):
      for c in range(2*r,b+1):
       for a in range(4*r+1):
        for e in range(8-2*r):
         for l in range(c-r+1):
          for j in range(b-c+1):
            if e+a+l+(b-c)+j<20:continue
            assert i<=3
            for k in range(1,b+1):
              if k==1 and b<=8:continue
              for matches in range(b-c+1):
               for eps in (0,1):
                if b-k+matches+eps+3*i+int(i==3)<20:continue
                assert (r,c,i,b,a,e,l,j)==(1,2,3,7,4,5,1,5)
                rows.add((eps,k,matches))
print('before sibling test',sorted(rows))
rows={(e,k,m) for e,k,m in rows if m<=5-e}
assert rows=={(0,2,5),(1,2,4)}
print('after sibling test',sorted(rows))
# Include reflections and test the remaining distance by breadth-first search.
hist=Counter()
for tail in permutations((3,4,5,6,7,8)):
    order=(2,)+tail
    if (order.index(5)-order.index(3))%7!=order.index(4) or order.index(4) not in (1,6):continue
    cycle=[tuple(sorted(e)) for e in zip(order,order[1:]+order[:1])]
    for keep in combinations(cycle,5):
        if (2,4) in keep or (3,5) in keep:continue
        dist={4:0};todo=[4]
        for x in todo:
            for e in keep:
                if x in e and sum(e)-x not in dist:
                    dist[sum(e)-x]=dist[x]+1
                    todo.append(sum(e)-x)
        assert dist[3]+2<=8
        hist[(order.index(4),dist[3])]+=1
print('direction and forced path lengths',sorted(hist.items()))
assert len(hist)==8 and sum(hist.values())==48
d=F(28,25);s=d-1
assert (1325-F(7,10)*1568)**2<159*327
assert (14*s)**2<3 and (16*s)**2<3*d*d
assert d/s*(1-d*s/4)>9
