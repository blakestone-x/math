# Independent internal audit: a nonstar among at least three components

**PASS, batch 2312.** Independent forest referee (AI, 2026-12-13 UTC).
Scope: nineteen sites, at least nine original diameter endpoints,
a diameter forest with at least three nontrivial components and
at least one nonstar, a unit cut, strict m<w. Either the unit
distance or the minimum occurs on at most nineteen unordered
pairs. This is not a statement for the weak gap or all stars,
nor is it formal verification or external peer review.

## Exact inputs

```
69b349d6ebb47bad482e4726dd8b87bdd3b096a39baed00ff5b9ece811846fd6  replay.txt
fa30e4da4da989104f4391ee06ad6a8b65dcca50bdf5b8bd79c0e14dc81c5799  theorem.md
95ee3ddfb2c1bf9d145e3fd9797826ed5e2c9c8ae0c002d17706c0ac114eb14b  verify.py
```

SHA-256 concatenating those bytes in this order:
`a95730be3a17b2c51793867bc51d0cb1d54074762b2ec3ab5ac99e2e49b8b777`.
I cold-replayed the author checker against [replay.txt](replay.txt).
The proof inputs are 1960 §§1–2, the abstract result of 1030,
the local pair argument in 2106 §1 and 2221(a) on the original
sites, all at `dbc4137f03d35c208495fb8eb2623bcbf4227971`.
No two-component threshold or fixed-hull result is needed.

## Reconstruction

* Choosing any cut gives two active chains. In the monotone
  diameter list the steps within a component are single steps.
  The wrap exchanges the two lists and supplies a simultaneous
  step. Each extra mate strictly inside a run is a leaf and
  counted once by a repeated single step. The remaining path
  retains all pivots, with two extreme mates each; no original
  path has more internal vertices. Hence R−2L is the pivot
  count and u the number of repetitions. These are counts on
  the original set. The cut gives two inactive sites even
  at a=17.
* A diameter from each of three different components yields
  the initial D≤2/√3 bound without any hidden assumption on
  the other components. Active unit slots can be counted
  directly: every retained path permits at most Rⱼ−3
  internal changes when Rⱼ≥3, and the L−r unoccupied jumps
  permit two legs each. The result R−d−2r counts marks even
  when a switch uses an omitted leaf. Adding 4r arms, c−r
  cuts and b−c+j other units as upper bounds gives
  j≥1+u+i+d−r and 2(u+i)≤18−R−d−c+r. At R=8 the condition
  u≥1 is needed to conclude i≤3.
* Among actives, the local strict comparisons leave only
  siblings. Subtract one possible gap per nonempty sibling
  list, including two distinct terminal lists in each
  nonstar, to get ε≤u+e. In the mixed theorem the scale
  and component hypotheses hold on the full forest. The
  minimum matching cannot use a cut endpoint, which has
  an inactive support. A matched E double requires a pivot
  with both its supports as mates, and no second such double
  may use that pivot. Thus j−v≤R−2L even if some doubles
  are unmatched. The minimum graph on B is a union of
  paths because b≤10. The contribution involving I is at
  most 3i+[i=3], including its internal edges; only a triangle
  leaves a surplus after the cover deduction.
* Substituting b=19−R−u−i and q=b−c−v yields
  2R+u+c+v+k−1≤17+i+e+[i=3]. Using the **lower** bound
  v≥1+u+i+d−r−R+2L on the left yields
  R+2u+2L+d−e+c−r+k−1≤16+[i=3]. Its five terms have
  lower bounds 9,6,1,1,0. Thus i=3 and all are tight.
  This forces a=R=9,u=0,L=3,d−e=1,c=2,r=k=1.
  The paths (5,2,2) and (4,3,2) are the only possible
  partitions. In each, three doubles consume all pivots.
  For (5,2,2) the only other matched site is a single;
  for (4,3,2) no single is matched. The corresponding
  (j,v,q,ε) are (4,1,4,0) and (5,2,3,1).
* With b=7,k=1 the actual cut ends lie on one path of
  at most six minimum edges between them. To rule it out,
  use both terminal edges of the nonstar and one edge
  from each remaining component. They have eight distinct
  endpoints and four distinct projective directions.
  Among those endpoints the four-vertex path still has
  its central extra diameter. The angle argument allows
  this: exchanging heads within a component costs at most
  D+1, not two. At most one of the four cyclic gaps is
  within a component. Even weakening to two strong gaps
  yields 4α+4β≤π. At D=9/8 the respective cosines are
  8/9 and 17/18, giving cosine of the sum
  (136−√595)/162<1/√2. Thus D<9/8 and
  6m<6(D²−1)/√3<1, excluding that path.

## Fresh diagnostic

Run `python3 -IB diagnostic.py` and compare with
[diagnostic.txt](diagnostic.txt). No author code is imported.
The enumeration uses multisets of pivot counts, distributes
the omitted leaves explicitly over all 15,638 resulting
placements, computes the unsupported charge by independent
sets and enumerates matched singles and doubles separately.
It recovers exactly the two rows above, checks the presence
or absence of the extra diameter link and tests all 21
possible cut spans on the seven-position path.
