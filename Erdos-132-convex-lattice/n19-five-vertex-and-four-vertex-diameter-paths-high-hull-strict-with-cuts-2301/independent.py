"""Independent diagnostics of active order, path partitions and full-degree debits."""
from itertools import permutations,combinations,product
from collections import Counter
D=[(0,1),(1,2),(2,3),(3,4),(5,6),(6,7),(7,8)]
matching=[D[k] for k in (0,3,4,6)]
clean=[set(e+f) for e,f in combinations(matching,2)
       if sum(a in e+f and b in e+f for a,b in D)==2]
assert len(clean)==5
def disjoint(x,y): return not set(x).intersection(y)
def crossing(o,e,f):
    a,b=sorted(o.index(x) for x in e)
    return sum(a<o.index(y)<b for y in f)==1
orders=[]
for tail in permutations(range(1,9)):
    o=(0,)+tail
    if any(disjoint(e,f) and not crossing(o,e,f) for e,f in combinations(D,2)): continue
    # A literal cut must alternate with every diameter.
    sep=[]
    for i,j in combinations(range(9),2):
        part=o[i:j]
        if all((a in part)^(b in part) for a,b in D): sep.append((i,j))
    assert len(sep)==2 and len(set(sum(sep,())))==4
    orders.append(o)
print("anchored orders with all D-crossings",len(orders))
edges=lambda size: list(combinations(range(size),2))
def minbc(i):
    # Explicitly enumerate every possible internal graph, and every degree-three flag set.
    stats=Counter()
    for k in range(1<<len(edges(i))):
        F=[e for j,e in enumerate(edges(i)) if k>>j&1]
        for deg in product(range(4), repeat=i):
            if any(deg[x]==deg[y]==3 for x,y in F): continue
            stats[sum(deg)+len(F)]+=1
    return stats
def parts(n,top):
    if n==0:yield ();return
    for j in range(min(top,n),0,-1):
        for p in parts(n-j,j): yield (j,)+p
res=set()
for c in range(2,11):
    for q in range(1, min(c//2,2)+1):
        for g in range(q,c//2+1):
            for i in range(11-c):
                b=10-i
                for marks,arms,doubs in product(range(8-2*q),range(4*q+1),range(b-c+1)):
                    units=marks+arms+c-g+b-c+doubs
                    if units<20: continue
                    assert i<=3
                    for part in parts(b,b-1):
                        pm=b-len(part)
                        for t in range(b-c+1):
                            if pm+t+max(minbc(i))<20:continue
                            res.add((i,b,c,q,g,marks,arms,doubs,t,pm))
                            # Five required B edges but C alone can cover at most four.
                            assert pm>2*c
assert res=={(3,7,2,1,1,5,4,5,5,5)}
print("i b c occupied cut-components marks arms doubles matched B-edges",sorted(res))
