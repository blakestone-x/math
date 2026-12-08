# The 12-point six-distance obstruction at n = 17

**Theorem (conditional only on the cited published classification).** Every set of 17 distinct planar points with at most eight distances that contains a 12-point subset with at most six distances determines exactly eight distances, exactly four of which occur between at most 17 unordered pairs. Consequently, in a 17-point counterexample to the first question of [Erdős–Pach #132](https://www.erdosproblems.com/132), **every 12-point subset has at least seven distances**.

This improves the [13-point obstruction](../n17-six-distance-core) by one vertex. It does not rule out all 17-point sets.

## Proof and exact enumeration

1. [Amit–Claude v3, Theorem 28](https://hexagonmath.org/pdf/2610.00534v3#page=17) gives one similarity class of 12-point five-distance sets and fourteen classes of 12-point six-distance sets. The checker reconstructs one representative of each by extending the pinned 10-point realizations with a six-distance cap, then verifying the counts and using the upstream exact similarity key.
2. Let a fixed representative have squared-distance palette S and let b = 8 − |S|. A new point uses at most b new squared radii to the base. If one new radius occurs at three anchors, those anchors are noncollinear and it is their circumcenter. Otherwise at least 12 − 2b anchors use old radii. An old-radius triple of noncollinear anchors determines the point by subtracting two squared-distance equations. The implementation may retain a candidate whose assigned first radius does not match: it recomputes the actual palette throughout, so this can only add search work, not a false accepted placement. The upstream routine checks that its anchor-triple list hits every subset of 12 − 2b anchors; a collinear subset of that size would fail the run. The routine enumerates all circumcenters and all old-radius assignments on the anchor triples; no floating-point filtering is used.
3. For each base the checker chooses all unordered five-element subsets of candidates, pruning only if their combined palette has already exceeded eight, including candidate-to-candidate distances. It counts every unordered pair exactly once and groups results by (number of distances, number with multiplicity 1–17). Across these fixed representatives there are 378 accepted placements, not necessarily 378 configurations up to similarity. All have profile (8,4). The finite steps use arithmetic over the rational numbers or an exact number field, as in the cited classification.
4. The Hopf–Pannwitz diameter bound gives at least one rare distance. In a counterexample each other distance occurs at least 18 times, so a 17-point counterexample has at most eight distances by counting 136 unordered pairs. Under the 12-point hypothesis it would then have four rare distances, a contradiction. In particular any two distance classes in a remaining candidate have union with vertex-cover number at least six, and in a diameter-free 12-subset all seven shorter distances must be present.

## Replay

Use Python 3 with SymPy. Save this block as `check12.py`. Use [Amit and Claude's upstream source at c2b14bc](https://github.com/alonamit1729/planar-distance-sets/tree/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances); pass its `seven-distances` directory to `python check12.py /path/to/seven-distances`. The needed files are `fewdist.py`, `fifteen/fifteen.py`, `data/L10.json`, and `data/solutions.json`. The first four output fields identify the representative in the upstream enumeration and its number of distances. The run classifies extensions of the 15 representatives; it does not regenerate the independent 10-point pattern certificates.

```python
"""12-point <=6-distance core extensions for Erdős-Pach 132."""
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
                if len(s)!=2: continue
                X=K.with_points(candidates[i] for i in s)
                for root in sol.embeddings:
                    X.root=root
                    key=(len(X.distances()), shape_key(X,root,sol.field))
                    if key not in shapes:
                        shapes[key]=(X,j,l,s,root)
    assert Counter(k for k,_ in shapes)=={5:1,6:14}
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
        if len(keep)==5:
            stats[len(counts),sum(0<v<=17 for v in counts.values())]+=1
            return
        for j in range(i,len(pts)-(4-len(keep))):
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
    assert total=={(8,4):378},total
    print("378 successful placements with <=8 distances; all have four rare distances.")
```
