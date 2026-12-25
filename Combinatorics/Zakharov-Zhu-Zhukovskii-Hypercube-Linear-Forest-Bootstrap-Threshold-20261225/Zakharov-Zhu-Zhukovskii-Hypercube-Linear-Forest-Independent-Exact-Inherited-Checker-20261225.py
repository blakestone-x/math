from itertools import permutations, product
from math import prod
from random import Random
def edge(u,v): return tuple(sorted((u,v)))
def path(v,w):
    vs=[v]
    for i in w: vs.append(vs[-1]^(1<<i))
    return vs,tuple(edge(a,b) for a,b in zip(vs,vs[1:]))
counts=0
for n in range(3,7):
    for R in range(3,min(n,5)+1):
        complete=set(); deleted={}
        for v in range(1<<n):
            for w in permutations(range(n),R):
                vs,es=path(v,w)
                fs=frozenset(es)
                complete.add(fs)
                for j in range(1,R-1):
                    ds=frozenset(es[:j]+es[j+1:])
                    if ds in deleted: assert deleted[ds]==(fs,es[j])
                    deleted[ds]=(fs,es[j])
                    # independently check original deleted edge is sole cross adjacency
                    cross=[edge(a,b) for a in vs[:j+1] for b in vs[j+1:] if (a^b).bit_count()==1]
                    assert cross==[es[j]]
        expected=(1<<(n-1))*prod(range(n-R+1,n+1))
        assert len(complete)==expected
        assert len(deleted)==(R-2)*expected
        counts+=len(deleted)
print('deleted geodesic edge sets verified',counts)
rng=Random(261240963)
nchecks=0
for R in range(2,10):
    d=2*R+1
    for trial in range(500):
        current=rng.randrange(1<<d); target=rng.randrange(1<<d); target_direction=rng.randrange(d)
        initial=rng.sample(range(d),R-1)
        history=list(initial)
        v=current
        def append(word):
            global v,nchecks
            for j in word:
                assert j not in history[-(R-1):]
                history.append(j)
                v^=1<<j
                assert len(set(history[-R:]))==R
                nchecks+=1
        diff=current^target
        toggles=[j for j in range(d) if diff>>j&1]
        for j in toggles:
            B=[b for b in range(d) if b not in set(history[-(R-1):])|{j,target_direction}][:R]
            assert len(B)==R
            old=v
            append(B+[j]+B)
            assert v==old^(1<<j)
        if not toggles:
            B=[b for b in range(d) if b not in set(history[-(R-1):])|{target_direction}][:R]
            append(B+B)
        assert v==target
        append([target_direction])
        assert v==target^(1<<target_direction)
print('memory tests 4000 target edges; appended flips',nchecks)
# Brute closure for simple path R in d=2R+1, small selected R.
for R in [2,3]:
    n=2*R+1
    allpaths=set()
    for v in range(1<<n):
        for w in product(range(n),repeat=R):
            vs,es=path(v,w)
            if len(set(vs))==R+1: allpaths.add(frozenset(es))
    active=set(path(0,list(range(R-1)))[1]); rounds=0
    while True:
        add=set()
        for P in allpaths:
            absent=P-active
            if len(absent)==1: add|=absent
        if not add: break
        active|=add; rounds+=1
    assert len(active)==n*(1<<(n-1))
    print('P_R actual closure',R,'n',n,'rounds',rounds,'edges',len(active))
