"""Literal finite geometry of the greedy row-33 step from the row-32 winner."""
from collections import Counter
from itertools import combinations
from parent import N,PARENT,PAIRS,candidate,breadth,circular_deletion_pattern

def cycle(x):
    x=tuple(x)
    i=x.index(min(x))
    return x[i:]+x[:i]

def preservation(b):
    src=[v for v in PARENT if v<=31 and v!=b]
    dst=[v-2 for v in PARENT if v>=3 and v!=b+2]
    assert cycle(v for v in src if v!=31)==cycle(dst)
    i=src.index(31)
    gap=src[i-1],src[(i+1)%len(src)]
    assert gap==(18,10)
    gap=tuple(v+2 for v in gap)
    assert gap==(20,12)
    assert [(PARENT[e-1],PARENT[e]) for e in range(N)].count(gap)==1
    assert (PARENT[-1],PARENT[0])==gap
    return {0}

def geometry(literal=True):
    assert N==32 and breadth(PARENT,True)==7
    cand={(c,g):candidate(c,g) for c in range(N) for g in range(N+1)}
    assert len(cand)==len(set(cand.values()))==1056
    byword={}
    for e in range(N):
        w=candidate(0,e)
        for h in range(N+1):
            v=w[h:]+w[:h]
            assert v not in byword
            byword[v]=e
    assert set(cand.values())==byword.keys()
    assert all(byword[v]==(c+g)%N for (c,g),v in cand.items())
    for b,(D,E) in zip((3,16),PAIRS):
        good={e for e in range(N) if circular_deletion_pattern(candidate(0,e),D)
              ==circular_deletion_pattern(candidate(0,e),E)}
        assert good==preservation(b)=={0}
    expected={11:(32,2),12:(32,1),13:(32,1),14:(32,2),24:(31,1),25:(31,1)}
    witnesses={}
    for e in range(N):
        q=candidate(0,e)
        for i,j in combinations(range(N+1),2):
            d=min(j-i,N+1-(j-i))
            if abs(q[i]-q[j])+d<4:
                assert e not in witnesses and max(q[i],q[j])==33
                witnesses[e]=min(q[i],q[j]),d
    assert witnesses==expected
    lin=set()
    cir=set()
    short=tuple(combinations(range(1,N+2),2))
    for (c,g),q in cand.items():
        if breadth(q)<4:lin.add((c,g))
        if breadth(q,True)<4:cir.add((c,g))
        if literal:
            complete={tuple(v-(a<v)-(b<v) for v in q if v!=a and v!=b) for a,b in short}
            assert (len(complete)==528)==((c,g) not in lin)
    assert lin<=cir and len(lin)==190 and len(cir)==198
    assert Counter((c+g)%N for c,g in cir-lin)=={e:d for e,(_,d) in expected.items()}
    print("1,056 unique addresses; 190 linear-bad and 8 extra circular-bad seams.")
    print("Only edge 0 (20|12) preserves either tracked circular equality.",flush=True)
    return lin,cir-lin

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    geometry()
