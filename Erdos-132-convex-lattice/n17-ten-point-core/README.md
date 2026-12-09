# The 10-point six-distance obstruction at n = 17

**Theorem.** A 17-point counterexample to the first question of [Erdős–Pach #132](https://www.erdosproblems.com/132) has at least seven distances in every 10-point subset. Equivalently, in the known eight-distance setting, the union of any two distance graphs needs at least eight vertices to cover its edges. This does not settle the 17-point case.

## Proof

1. The standard planar diameter bound ensures at least one distance with multiplicity at most 17. A counterexample has exactly one; every other distance occurs at least 18 times. With 136 pairs, there are at most eight distances in total. Take any putative 10-point subset with at most six distances, and denote its squared-distance set by \(S\). [Amit–Claude v3, Proposition 6](https://hexagonmath.org/pdf/2610.00534v3) covers these by 282 exact realizations, not all distinct up to similarity. This checker uses their pinned data, covering 229 algebraic solutions and their 282 admissible real embeddings.
2. The [eleven-point obstruction](https://github.com/blakestone-x/math/blob/96840a28cf4ade0692c81ce7ac7b93d1010c7851/Erdos-132-convex-lattice/n17-eleven-point-core/README.md) already forbids any eleven-point subset with at most six distances in a counterexample. Thus each of the seven new points introduces at least \(7-|S|\) new squared radii to the ten old points, and at most \(b=8-|S|\).
3. Generate a complete candidate list. A repeated new radius at three anchors gives a circumcenter. Otherwise, at least \(10-2b\) old points use radii in \(S\); if three such anchors are noncollinear, their radii determine the candidate by linear equations. When the anchor-cover test cannot certify this shortcut, use the pinned upstream `fourteen.candidates` routine, which adds the collinear cases. A twice-used new radius yields a perpendicular bisector; two intersecting bisectors fix the candidate, or one bisector and an old-radius difference line do. If the relevant lines coincide, or no new radius repeats, the candidate is the foot on the old anchor line plus or minus a perpendicular offset obtained by intersecting two old circles. The routine represents these offsets as square roots over the base field. For genuine nonsquares it compares squared radii as pairs of base-field coefficients in the quadratic extension. The replay asserts that none of those candidates survives the upper radius budget; no approximate pair comparisons or discarded unresolved radicals remain.
4. Enumerate unordered seven-element completions. Reject a prefix only when it has more than eight distances; also apply the per-point lower bound from step 2. All field-valued candidates and their pairwise distance equalities are preserved under each real embedding of the base field. There are **223 retained placements** when counting each algebraic coordinate list once; they are not similarity classes and this is not a count over distinct real embeddings. Recount all 136 pairs for every placement. None has exactly one distance of multiplicity at most 17, proving the exclusion. The two-color vertex-cover claim follows by deleting a cover of at most seven vertices and keeping any ten remaining ones.

## Replay

Use Python 3 and SymPy (tested with 1.14). In the `seven-distances` directory of the [pinned upstream commit](https://github.com/alonamit1729/planar-distance-sets/tree/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances), save this as `check10.py` and run `PYTHONPATH=fourteen python check10.py`. Required inputs and Git blob IDs: `fewdist.py` `0beea0805d687670e8ecae5c9e04b10ac6771131`; `data/L10.json` `b49a49d183e5d6a8187af99674c472ea651765d8`; `data/solutions.json` `1846a0723a220a7f1db69ff42a62055ca57402cb`; `fifteen/fifteen.py` `d5840ecc2cbc5b70f75f7090e444fa1040ecb5c1`; `fourteen/fourteen.py` `9211ecfb0bf94e620023af3b98a0a16c9f7fa519`. The ten-point classification is an input, not re-proved here.

```python
from collections import Counter
from itertools import combinations
import fewdist as fd
from fourteen import candidates, irrational_ok, sqrt_in_field
from pathlib import Path

def exact_search(K, choice, old, b):
    pts=list(choice)
    masks=[choice[p] for p in pts]
    pair={(i,j):K.d2(pts[i],pts[j]) for i,j in combinations(range(len(pts)),2)}
    tested=0
    bad=[]
    def walk(first, keep, new):
        nonlocal tested
        if len(keep)==7:
            tested+=1
            C=Counter(K.d2(p,q) for p,q in combinations([*K.points,*[pts[j] for j in keep]],2))
            assert sum(C.values())==136 and len(C)<=8
            if sum(v<=17 for v in C.values())==1:
                bad.append(keep)
            return
        for j in range(first, len(pts) - (6-len(keep))):
            pn=new|masks[j]
            if len(pn)>b: continue
            v=pn|({pair[i,j] for i in keep}-old)
            if len(v)<=b:
                walk(j+1,keep+[j],v)
    walk(0,[],frozenset())
    return tested,bad

def check(K,F,roots):
    old=K.distances()
    b=8-len(old)
    try:
        good=fd.candidate_points(K,b)
        irr=[]
    except ValueError as e:
        if "points are collinear" not in str(e): raise
        good,irr=candidates(K,b)
    residual=[]
    for f,nv,c in irr:
        if F is not None and not any(F.sign(c,j)>0 for j in roots):
            continue
        r=sqrt_in_field(c,F)
        if r is None:
            if irrational_ok(K,b,(f,nv,c)):
                residual.append((f,nv,c))
            continue
        for z in (-r,r):
            y=(f[0]+z*nv[0],f[1]+z*nv[1])
            if y in K.points: continue
            new=frozenset(K.d2(y,p) for p in K.points)-old
            if 7-len(old)<=len(new)<=b: good[y]=new
    good={p:r for p,r in good.items() if len(r)>=7-len(old)}
    t,bad=exact_search(K,good,old,b)
    return len(good),len(residual),t,len(bad)

def one(j):
    rows=[]
    for k,sol in enumerate(S[j]):
        if not sol.embeddings:
            continue
        X=fd.place(sol.pattern,sol.lengths)
        result=check(X,sol.field,sol.embeddings)
        rows.append((j,k,len(sol.embeddings),len(X.distances()),*result))
    return rows

if __name__ == "__main__":
    from multiprocessing import Pool
    P=fd.load_patterns(Path('data/L10.json'))
    S=fd.load_solutions(Path('data/solutions.json'),P)
    with Pool(4) as pool:
        rows=[row for group in pool.imap_unordered(one,range(len(S))) for row in group]
    assert len(rows)==229 and sum(x[2] for x in rows)==282
    assert sum(x[6] for x in rows)==223
    assert all(x[5]==0 and x[7]==0 for x in rows)
    print("282 real embeddings; 223 accepted placements; no counterexample and no unresolved radical candidates.")
```
