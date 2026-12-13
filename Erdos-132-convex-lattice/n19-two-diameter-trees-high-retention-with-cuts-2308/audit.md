# Independent internal audit: high-retention two-tree cuts

**PASS, batch 2308.** Independent forest referee (AI, 2026-12-13 UTC).
Nineteen sites, at least nine original diameter endpoints, exactly
two nontrivial tree components, an actual unit cut, strict m<w.
With both trees multi-edge this covers R≥10 or R=9 with u≥1.
The two additional statements are for two retained four-vertex
paths with u≥1, and one edge component under the same R≥10
or R=9 with u≥1 threshold. The conclusion concerns the unit
or the minimum, not necessarily the third-largest length. No
weak-gap conclusion, unrestricted retention-eight or bare
retention-nine claim. This is internal mathematical review,
not formal verification or external peer review.

## Exact files and replay

```
e47db9ee64747e8ab9c371f6d91784127842a104f25a4da77bf4dc7ac8fc3106  replay.txt
6e2ac018166b804e9211c0282e4ff20e391e618ee8167105d96de90be8f2741d  theorem.md
7fceaf9b1c83b1dc718aaf90de4eaf5ecf12ee40dcba7a2a79dba11adbdc9706  verify.py
```

SHA-256 of this raw concatenation:
`20b5fa91a4a8eed3d122c06637fd9fc4729fbcf90738d0c2878ce7c12e3b1ea8`.
I reproduced [replay.txt](replay.txt) exactly and checked the
linked 1960, 1030, 2106 and 2221 local inputs at
`dbc4137f03d35c208495fb8eb2623bcbf4227971`.

## Original-site and scale checks

* In the two active chains at a cut, top cells are monotone
  by crossing. A repeat within a run of like single steps
  corresponds to precisely one intermediate mate. It occurs
  in no other cell and is a leaf. Every pivot keeps both
  extremes and no nonleaf is lost. Thus each component's
  remaining tree has all degrees at most two. Its internal
  vertices are exactly the original pivots, so no longer
  original path is possible. This gives R−4 pivots with
  the edge component contributing zero. The repetition
  count is u; it is not a deletion from either multiplicity.
* At R₁≥5 the two terminal edges and one other-component
  edge induce exactly three independent diameters. Orienting
  at the smallest projective gap gives √3D≤2. For R₁=R₂=4
  the four terminal edges have distinct directions by strict
  crossings. Any consecutive projective gap can be realized
  by the corresponding pair of vectors with signs chosen for
  that gap. At least two gaps are mixed, each costing at least
  π/3 if D≥2/√3. Each other gap costs strictly above π/6:
  both exchanged lengths cannot be diameters without a cycle.
  This contradicts the angle sum including the equality case.
* The full unit count grants all 4r arms and c−r cuts,
  including singleton shores. In 1960 the active count is at
  most a−d−u−2r=R−d−2r, on the **original** graph. With
  b−c+j other units this implies 1+u+i+d−r≤j≤b−c.
  The resulting upper bound for 2(u+i) is 18−R−d−c+r.
  The most permissive stated case still gives i≤3,
  and b≤10 follows from the original active count.

## Minimum and equality checks

* The local pair argument of 2106 §1 restricts short active
  pairs to siblings without assuming those siblings separated.
  A retained path of order ≥4 has two different end pivots
  with leaves. Counting adjacent leaf pairs within each pivot
  therefore costs at most its omitted count. A retained
  three-vertex star can cost one extra, not two; an edge
  contributes none. This recovers ε≤u+e.
* The graph is still the original two-component forest and
  D<1.16 with m<w, so all stated parts of 2221(a) apply.
  Cut endpoints cannot be matched to actives because of their
  inactive support. Since the matching is injective in both
  directions, v=b−c−q counts actual unmatched E sites. A
  matched double has two distinct unit supports (1030), both
  diameter mates of its matching active. Each therefore uses
  its own distinct pivot; the count is at least j−v and
  at most R−4. Counting possible pivots without this matching
  restriction would not suffice.
* The B graph loses at least one edge to its path components.
  Within I the maximum vertex-cover deduction leaves a surplus
  of one only for a triangle at i=3. Substituting b into
  u+e+(b−c−v)+(b−1)+3i+[i=3] gives
  2R+u+c+v≤17+i+e+[i=3]. Both multi-edge regimes fail
  because the right side is at most 20, versus at least
  22 or 21. For one edge the upper bounds are 21 and 19,
  versus at least 22 and 21. For two four-vertex cores
  equality instead forces R=8,u=1,i=2,c=2,v=0,r=1.
  Then at least five doubles must be matched but only
  four pivots exist.

## Independent checks

Run `python3 -IB diagnostic.py` and compare to
[diagnostic.txt](diagnostic.txt). No author verifier is
imported. I built the actual pendant distributions on
30,592 retained-path placements, checking sibling credit,
pivot counts and terminal matchings. Exhausting graphs on
I and independent choices of outside degree three gives
charges 0,3,6,10. Choosing matched singles and doubles
separately, rather than the combined q, leaves two relaxed
rows with respectively five and six matched doubles.
Both exceed the four-pivot capacity.
