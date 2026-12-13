"""Independent finite checks for the high-retention strict-cut theorem."""
from itertools import combinations,product
from collections import Counter
from fractions import Fraction as Q

def split(n,k):
    if k==1:
        yield (n,)
    else:
        for a in range(n+1):
            for L in split(n-a,k-1):yield (a,)+L

def branch(x,y,u):
    R=x+y
    if x==y==4 and u:return 'four_four'
    if R>=10 or (R==9 and u):return 'edge' if y==2 else 'main'

def trees(x,y,u):
    # Realize all distributions of omitted leaves on both retained paths.
    # Tree labels 0..x-1 and x..x+y-1, then all surplus pendant leaves.
    base=[(j-1,j) for j in range(1,x+y) if j!=x]
    pivots=list(range(1,x-1))+list(range(x+1,x+y-1))
    n=0
    for z in split(u,len(pivots)):
        adjacency=[set() for _ in range(x+y+u)]
        extra=[v for v,h in zip(pivots,z) for _ in range(h)]
        for i,j in base+list(enumerate(extra,x+y)):
            adjacency[i].add(j)
            adjacency[j].add(i)
        core=[i for i,M in enumerate(adjacency) if len(M)>1]
        assert core==pivots and len(core)==x+y-4
        assert sum(max(0,len(M)-2) for M in adjacency)==u
        sibling=sum(max(0,sum(len(adjacency[j])==1 for j in M)-1) for M in adjacency)
        assert sibling<=u+(y==3)
        if x>=5:
            triple={0,1,x-2,x-1,x,x+1}
            assert len(triple)==6 and all(len(adjacency[j]&triple)==1 for j in triple)
        else:assert x==y==4
        n+=1
    return n

def interior(i):
    # Explore all minimum graphs on the unsupported vertices, and all
    # independent choices of vertices attaining external degree three.
    best=-1
    L=list(combinations(range(i),2))
    for m in product([0,1],repeat=len(L)):
        for three in product([0,1],repeat=i):
            if any(q and three[x] and three[y] for (x,y),q in zip(L,m)):continue
            best=max(best,sum(m)+2*i+sum(three))
    return best

charge=[interior(i) for i in range(4)]
assert charge==[0,3,6,10]
print("max contributions from I for i=0,1,2,3:",charge)
# The projective colorings of four vectors have two or four changes of component.
switches=Counter()
for p in combinations(range(4),2):
    switches[sum((j in p)!=((j+1)%4 in p) for j in range(4))]+=1
assert switches=={2:4,4:2}
assert Q(4,3)<Q('1.16')**2
print("four-vector component switch counts",sorted(switches.items()))

shapes=Counter();placements=Counter();unit=Counter();ties=set()
for a in range(9,18):
    for x in range(4,a-1):
        for y in range(2,min(x,a-x)+1):
            u=a-x-y
            key=branch(x,y,u)
            if not key:continue
            shapes[key]+=1
            placements[key]+=trees(x,y,u)
            for b in range(2,19-a+1):
                i=19-a-b
                for r in (1,2):
                    # Slots: per path max(Rj-3,0) switches, plus two
                    # possible legs per vacant jump.
                    marks=max(x-3,0)+max(y-3,0)+2*(2-r)
                    for c in range(2*r,b+1):
                        for singles in range(b-c+1):
                            j=b-c-singles
                            if marks+4*r+(c-r)+singles+2*j<20:continue
                            unit[key]+=1
                            assert i<=3
                            # Independently choose how many singles and
                            # doubles are genuinely matched at the minimum.
                            for ms in range(singles+1):
                                for md in range(j+1):
                                    cost=(u+(y==3))+charge[i]+(b-1)+ms+md
                                    if cost<20:continue
                                    ties.add((x,y,u,i,r,c,j,ms,md))
                                    assert md>(x-2)+(y-2)
print("size triples",sorted(shapes.items()))
print("all omitted-leaf distributions",sorted(placements.items()))
print("unit-rich integer rows",sorted(unit.items()))
print("before pivot capacity (x,y,u,i,r,c,j,matched singles,matched doubles)",
      sorted(ties))
assert ties=={(4,4,1,2,1,2,5,1,5),(4,4,1,2,1,2,6,0,6)}
print("after pivot capacity: none")
