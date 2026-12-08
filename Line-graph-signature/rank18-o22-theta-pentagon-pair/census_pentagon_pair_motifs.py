#!/usr/bin/env python3
"""Structural incidence only, on the exact frozen 8192-row dump."""
from collections import Counter
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import sys

DUMP_SHA = "a541d39904375bc4b5ef65925ac2808ee9bd088b40b347d25eb8a4de69eebb2a"

def pentagons(adj):
    for root in range(22):
        def extend(path, seen):
            final=path[-1]
            if len(path)==5:
                if root in adj[final] and path[1]<final:
                    yield tuple(path)
                return
            for v in adj[final]:
                if v>root and not (seen>>v)&1:
                    yield from extend(path+[v],seen|(1<<v))
        yield from extend([root],1<<root)

def edges(path):
    return {tuple(sorted((a,b))) for a,b in zip(path,path[1:]+path[:1])}

def audit(dump):
    data=Path(dump).read_bytes()
    assert sha256(data).hexdigest()==DUMP_SHA
    counts=Counter()
    by_num=Counter()
    for line in data.splitlines():
        if not line.startswith(b"seed "):
            continue
        left, right=line.split(b" :")
        _,sid,_,p,_,pentamasks,_,resid=left.split()
        assert int(sid)==counts["seeds"]
        counts["seeds"]+=1
        adj=[set() for _ in range(22)]
        for e in right.split():
            a,b=map(int,e.split(b"-"))
            assert 0<=a<b<22 and b not in adj[a]
            adj[a].add(b);adj[b].add(a)
        assert all(len(r)==3 for r in adj)
        penta=[(set(t),edges(t)) for t in pentagons(adj)]
        assert len(penta)==int(p)
        clean=absorb=0
        for (a,E),(b,F) in combinations(penta,2):
            if a.isdisjoint(b):
                continue
            assert len(a&b)==2 and len(E&F)==1
            u,v=next(iter(E&F))
            assert a&b=={u,v}
            both=a|b
            spokes={}
            actual=set()
            for q in both:
                actual.update(tuple(sorted((q,z))) for z in adj[q]&both)
                z=adj[q]-both
                if q in (u,v):
                    assert not z
                else:
                    assert len(z)==1
                    spokes[q]=next(iter(z))
            assert actual==E|F and len(actual)==9
            if len(set(spokes.values()))==6:
                clean+=1
                continue
            assert len(set(spokes.values()))==5
            mid_a,= [q for q in a-{u,v} if not adj[q]&{u,v}]
            mid_b,= [q for q in b-{u,v} if not adj[q]&{u,v}]
            x=spokes[mid_a]
            assert x==spokes[mid_b]
            assert {q for q in spokes if spokes[q]==x}=={mid_a,mid_b}
            orig_ext=set(spokes.values())-{x}
            extra=adj[x]-both
            assert len(extra)==1 and not (extra&orig_ext)
            absorb+=1
        by_num[len(penta)]+=1
        counts["clean_module_occurrences"]+=clean
        counts["absorbed_module_occurrences"]+=absorb
        counts["seeds_with_clean"]+=bool(clean)
        counts["seeds_with_absorbed"]+=bool(absorb)
        counts["seeds_with_both"]+=bool(clean and absorb)
        if clean or absorb:
            counts["seeds_with_at_least_one"]+=1
            counts["post_pentagon_masks_on_those"]+=int(pentamasks)
            counts["post_hexagon_masks_on_those"]+=int(resid)
        else:
            counts["seeds_without_any"]+=1
            counts["post_pentagon_masks_elsewhere"]+=int(pentamasks)
            counts["post_hexagon_masks_elsewhere"]+=int(resid)
            assert len(penta)<=4
    assert counts["seeds"]==8192
    assert counts["seeds_with_at_least_one"]==8192
    assert counts["seeds_with_clean"]==8123
    assert counts["seeds_with_absorbed"]==953
    assert counts["seeds_with_both"]==884
    assert counts["clean_module_occurrences"]==27377
    assert counts["absorbed_module_occurrences"]==1145
    assert counts["post_hexagon_masks_on_those"]+counts["post_hexagon_masks_elsewhere"]==41568553
    assert counts["post_pentagon_masks_on_those"]+counts["post_pentagon_masks_elsewhere"]==559483691
    print(*sorted(counts.items()),sep="\n")
    print("pentagons per seed",sorted(by_num.items()))

if __name__=="__main__":
    assert len(sys.argv)==2
    audit(sys.argv[1])
