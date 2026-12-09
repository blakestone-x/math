# The 11-point six-distance obstruction at n = 17

**Theorem (using the cited planar classification).** If 17 distinct planar points determine at most eight distances and contain an 11-point subset determining at most six distances, then they determine exactly eight distances, of which exactly four occur in at most 17 unordered pairs.

Consequently, every 11-point subset of a 17-point counterexample to the first question of [Erdős–Pach #132](https://www.erdosproblems.com/132) has at least seven distances. In particular, the union of any two distinct distance graphs of a counterexample has vertex-cover number at least seven. This improves the [12-point obstruction](../n17-twelve-point-core); it does not settle the 17-point or unrestricted case.

## Proof

1. [Amit–Claude v3, Theorem 28](https://hexagonmath.org/pdf/2610.00534v3#page=17) classifies the 11-point configurations with at most six distances: four five-distance and 64 six-distance similarity classes. Reconstruct these using their pinned ten-point configurations and all one-point extensions with at most six distances. Use the exact similarity key at every real embedding, and verify the two class counts.
2. Fix one representative with squared-distance palette \(S\). Each extra point introduces at most \(b=8-|S|\) distinct new squared radii to its 11 anchors. A new squared radius occurring at least three times makes the point a circumcenter of three noncollinear anchors. Otherwise at least \(11-2b\) anchors have radii from \(S\). The pinned routine explicitly verifies, for each representative, that every such subset contains one of its chosen noncollinear anchor triples; it fails rather than silently skipping a collinear exception. Three noncollinear anchors and the known squared radii determine the point by two linear equations after subtraction. List all circumcenters and all anchor-triple radius assignments, deduplicate, and filter by recomputing the actual squared radii (so extra candidates from the linear equations are harmless).
3. Enumerate all choices of six distinct candidates, pruning only when the palette already exceeds eight, including distances between candidates. Count all unordered pairs in every retained configuration. Exact rational or number-field arithmetic gives **2,387 accepted placements** across the 68 representatives. These are placements relative to fixed bases, not isomorphism classes. All have eight distances and exactly four with multiplicity at most 17.
4. The standard planar diameter bound gives at least one distance occurring at most 17 times. A counterexample to the first question has exactly one such distance, so the 136 unordered pairs allow at most seven other distances (each occurs at least 18 times). The theorem then excludes an 11-point subset with at most six distances. If two distinct distance graphs had a joint vertex cover of size at most six, deleting it and retaining any 11 remaining vertices would eliminate both distances, leaving at most six. This is a contradiction.

## Replay

Save the following block as `check11.py` and run `python check11.py /path/to/seven-distances` with Python 3 and SymPy (tested with 1.14). Use [upstream commit c2b14bc](https://github.com/alonamit1729/planar-distance-sets/tree/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances). Git blob IDs: `fewdist.py` `0beea0805d687670e8ecae5c9e04b10ac6771131`; `data/L10.json` `b49a49d183e5d6a8187af99674c472ea651765d8`; `data/solutions.json` `1846a0723a220a7f1db69ff42a62055ca57402cb`; `fifteen/fifteen.py` `d5840ecc2cbc5b70f75f7090e444fa1040ecb5c1`. The run does not independently regenerate the upstream ten-point pattern certificates.

```python
"""11-point <=6-distance core extensions for Erdős-Pach 132."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys
ROOT=Path(sys.argv[1]).resolve()
sys.path.insert(0,str(ROOT/"fifteen"))
import fewdist as fd
from fifteen import shape_key

def cores():
    patterns=fd.load_patterns(ROOT/"data"/"L10.json")
    solutions=fd.load_solutions(ROOT/"data"/"solutions.json",patterns)
    shapes={}
    for j, sols in enumerate(solutions):
        for l, sol in enumerate(sols):
            K=fd.place(sol.pattern,sol.lengths)
            candidates,subs=fd.grow(K,6-len(K.distances()))
            for s in subs:
                if len(s)!=1: continue
                X=K.with_points(candidates[i] for i in s)
                for root in sol.embeddings:
                    X.root=root
                    key=(len(X.distances()), shape_key(X,root,sol.field))
                    if key not in shapes:
                        shapes[key]=(X,j,l,s,root)
    assert Counter(k for k,_ in shapes)=={5:4,6:64}
    return shapes.values()

def check(K):
    old=K.distances()
    b=8-len(old)
    choice=fd.candidate_points(K,b)
    pts=list(choice)
    dc={(i,j):K.d2(pts[i],pts[j]) for i,j in combinations(range(len(pts)),2)}
    base=Counter(K.d2(x,y) for x,y in combinations(K.points,2))
    extras=[Counter(K.d2(x,y) for x in K.points) for y in pts]
    stats=Counter()
    def search(i,keep,new,counts):
        if len(keep)==6:
            stats[len(counts),sum(0<v<=17 for v in counts.values())]+=1
            return
        for j in range(i,len(pts)-(5-len(keep))):
            if len(new|choice[pts[j]])>b: continue
            vals=[dc[k,j] for k in keep]
            used=new|choice[pts[j]]|(set(vals)-old)
            if len(used)>b: continue
            cnt=counts+extras[j]+Counter(vals)
            search(j+1,keep+[j],used,cnt)
    search(0,[],frozenset(),base)
    return len(pts),dict(stats)

if __name__=="__main__":
    total=Counter()
    for K,j,l,s,root in cores():
        n,cases=check(K)
        print(j,l,s, len(K.distances()),n,cases,flush=True)
        total.update(cases)
    assert total == {(8, 4): 2387}, total
    print('2,387 accepted placements; every one has eight distances and four rare distances.')
```
