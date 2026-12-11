"""Audit (and optionally re-run) pinned Amit--Claude ranks for the <=10-edge cases.

Usage: python check.py ../planar-distance-sets [--replay]
For --replay install python-flint 0.9.0; the archived-record audit uses the stdlib.
"""
from argparse import ArgumentParser
from collections import Counter
from itertools import combinations
from pathlib import Path
import json, subprocess, sys

PIN = "c2b14bc8c617fbcb1ef8eea993b1185acc4d5642"
P = ArgumentParser(description=__doc__)
P.add_argument("checkout", type=Path)
P.add_argument("--replay",action="store_true")
args = P.parse_args()
root=args.checkout.resolve()

def read(path):
    return subprocess.check_output(["git","-C",str(root),"show",f"{PIN}:eight-distances/{path}"],text=True)

def meets(e,f):
    a,b=e; c,d=f
    return bool({a,b}&{c,d}) or ((a<c<b)!=(a<d<b))

def canon(edges,m):
    return min(tuple(sorted(tuple(sorted(((s*a+r)%m,(s*b+r)%m))) for a,b in edges))
               for r in range(m) for s in (-1,1))

def enumerate_small(m):
    """A seven-matching is forced by the proof. Its crossing order is unique."""
    all_edges=list(combinations(range(m),2)); got=set()
    for ends in combinations(range(m),14):
        M=tuple(zip(ends[:7],ends[7:]))
        assert all(meets(a,b) for a,b in combinations(M,2))
        opts=[e for e in all_edges if e not in M and all(meets(e,f) for f in M)]
        for n in range(4):
            for ext in combinations(opts,n):
                if all(meets(e,f) for e,f in combinations(ext,2)) and len({a for e in M+ext for a in e})==m:
                    got.add(canon(M+ext,m))
    return got

def get_lines(filename):
    return [json.loads(x) for x in read(filename).splitlines() if x.strip()]

def canon_set(g): return tuple(tuple(e) for e in g)

for m in (14,15):
    graphs=list(map(canon_set,json.loads(read(f"independent/graphs{m}.json"))))
    assert graphs==list(map(canon_set,json.loads(read(f"graphs{m}.json"))))
    assert len(set(graphs))==len(graphs)=={14:106,15:783}[m]
    wanted=[i for i,g in enumerate(graphs) if len(g)<=10]
    assert {graphs[i] for i in wanted}==enumerate_small(m)
    assert len(wanted)=={14:21,15:48}[m]
    rows=get_lines(f"independent/rank{m}_a.jsonl")+get_lines(f"independent/rank{m}_b.jsonl")
    R={x["i"]:x for x in rows}
    assert len(rows)==len(R)==len(graphs) and set(R)==set(range(len(graphs)))
    if args.replay:
        impl=root/"eight-distances/independent/ranksearch.py"
        assert impl.read_text()==read("independent/ranksearch.py")
        sys.path.insert(0,str(impl.parent))
        from ranksearch import search
    kept={}
    for i in wanted:
        row=R[i]
        assert "error" not in row and not row["survivors"] and row["stats"].get("nodes",0)>0
        circ={int(k):v for k,v in row["circles"].items()}
        if args.replay:
            stat, circles, remaining=search(m,graphs[i])
            assert not remaining and dict(circles)==circ and dict(stat)==row["stats"],(m,i)
        if circ:
            assert set(circ)=={m}
            kept[i]=circ[m]
            assert m==14 and graphs[i]==tuple((a,a+7) for a in range(7))
    assert kept==({105:14} if m==14 else {})
    print(f"{m} endpoints: {len(wanted)} graphs, {sum(kept.values())} circle leaves; retained graph IDs {sorted(kept)}")

# Additional cross-check against the original implementation’s 14 endpoint log.
# Its graph IDs index survivors14.json, not the independent full list.
m=14
g0=list(map(canon_set,json.loads(read("survivors14.json"))))
rows=get_lines("sub14_leaf.jsonl")
L={x["i"]:x for x in rows}
assert len(rows)==len(L)==105 and set(L)==set(range(105))
k={}
for i,e in enumerate(g0):
    if len(e)<=10:
        assert "error" not in L[i] and not L[i]["survivors"]
        if L[i]["circles"]:
            k[e]=L[i]["circles"]
assert k=={tuple((a,a+7) for a in range(7)):{"14":14}}
print("Original m=14 log agrees on the matching and all 14 circle leaves.")
