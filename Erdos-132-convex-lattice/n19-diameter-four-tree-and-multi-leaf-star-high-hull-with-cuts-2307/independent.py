"""Independent 2307 check: original run lengths before deleting leaves."""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, product
assert __debug__

def crosses(e,f):
    if set(e)&set(f): return True
    a,b=sorted(e)
    return sum(a<t<b for t in f)==1

def possible_mark(e,D):
    for f in D:
        if crosses(e,f): continue
        x,y,z,r=sorted(e+f)
        if (x,z) not in D or (y,r) not in D: return False
    return True

def original(u,l,h,j,t,lead,last):
    row=[lead]*l + [1-lead]*(h+1) + [lead]*j + [2] + [last]*(t-1)
    i,jj=0,1+row.count(0)+row.count(2)
    D={(i,jj)}
    for step in row:
        i+=step!=1; jj+=step!=0
        D.add((i,jj))
    a=8+u
    V=list(range(a))
    assert jj==a-1 and len(D)==a-2
    assert all(crosses(e,f) for e,f in combinations(D,2))
    N=[{x for x in V if tuple(sorted([x,v])) in D} for v in V]
    assert all(N)
    pivot=[v for v in V if len(N[v])>1]
    assert len(pivot)==4
    inner=set().union(*(set(sorted(N[v])[1:-1]) for v in pivot))
    assert len(inner)==u and all(len(N[v])==1 for v in inner)
    leafgroups=[N[v]-set(pivot) for v in pivot]
    assert sorted(map(len,leafgroups))==sorted([l,h,j,t])
    eps=sum(max(0,len(g)-1) for g in leafgroups)
    assert eps==u+1-int(h>0)
    K=[v for v in V if v not in inner]
    d={(K.index(x),K.index(y)) for x,y in D if x in K and y in K}
    assert len(d)==6
    # Verify the three induced edges directly on the original graph,
    # without assuming the labels of its canonical reduction.
    assert any(len(S:=set().union(*triple))==6 and
               sum(set(e)<=S for e in d)==3 for triple in combinations(d,3))
    jumps=[(2*x+1,2*y+1) for x,y in combinations(V,2)
           if all(crosses((2*x+1,2*y+1),(2*v,2*w)) for v,w in D)]
    assert len(jumps)==2 and len(set().union(*jumps))==4
    moves=[(v,w) for v,w in combinations(V,2)
           if (v,w) not in D and possible_mark((v,w),D)]
    for r in (1,2):
        for occ in combinations(jumps,r):
            candidates=[(x,y) for x,y in moves if all(crosses(e,(2*x,2*y)) for e in occ)]
            assert len(candidates)<=6-2*r
    return eps

allcounts=Counter(); shapes={}
for u in range(1,10):
    shapes[u]=[]
    for a,b,c in combinations(range(u+3),3):
        l,h,j,t=a+1,b-a-1,c-b,u+4-c
        assert l+h+j+t==4+u and min(l,j,t-1)>0 and h>=0
        caps={original(u,l,h,j,t,p,tap) for p,tap in product(range(2),repeat=2)}
        assert len(caps)==1
        shapes[u].append(((l,h,j,t),caps.pop()))
        allcounts[u]+=4
print('original diagrams by u',sorted(allcounts.items()),'total',sum(allcounts.values()))
assert sum(allcounts.values())==2856

# Count directly on the nineteen sites. Start with a = active, b = supported
# isolate count and i leftover; try all cut counts and active mark deficits.
rows=set(); exact=set(); placements=set()
for a in range(9,18):
    u=a-8
    for b in range(2,20-a):
        i=19-a-b
        for c in range(2,b+1):
            for r in range(1,min(c//2,2)+1):
                for j in range(b-c+1):
                    for o in range(min(j,4-2*r)+1):
                        s=j-o
                        if s>4: continue
                        unit_hi=(6-2*r)+4*r+c-r+b-c+j
                        if unit_hi<20:continue
                        rows.add((a,i,b,c,r,j,o))
                        assert s and i<=2
                        # For each active minimum total, allow every
                        # shortfall from q_max + max path-edge budget.
                        for eps in range(u+2):
                            qmax=b-c-o
                            slack=eps+qmax+b-1+3*i-20
                            for extra in range(min(slack,b-1)+1):
                                k=1+extra
                                for qm in range(min(qmax,slack-extra)+1):
                                    q=qmax-qm
                                    row=(a,i,b,c,r,s,o,eps,k,q)
                                    exact.add(row)
                                    for shape,ecap in shapes[u]:
                                        if ecap>=eps:
                                            placements.add((row,shape))

print('unit rows',len(rows),'joint',sorted(exact))
assert len(rows)==124
assert exact=={(9,1,9,2,1,4,0,2,1,7),(9,2,8,2,1,4,1,2,1,5)}
for row in sorted(exact):
    physical={shape for p,shape in placements if p==row}
    print(row,'ordered leaf placements',sorted(physical))
    assert physical=={(1,0,1,3),(2,0,1,2),(1,0,2,2)}
assert Q(4,3)<Q(29,25)**2 and Q(1,27)<Q(3,64)

# The signed bilinear identity ending the three-leaf row,
# coordinatewise, by exact coefficient expansion.
def prod(i,j,k,l,c=1):
    P=Counter()
    for x,y in product((i,j),(k,l)):
        P[tuple(sorted((x,y)))]+=c*(-1)**((x==j)+(y==l))
    return P
pol=Counter()
for x,y,t in [(0,4,1),(1,5,1),(1,4,-1),(0,5,-1)]:
    pol.update(prod(x,y,x,y,t))
pol.subtract(prod(0,1,5,4,2))
assert not any(pol.values())
print('scale and signed identity pass')
