# Independent internal audit: seven active endpoints and no cuts

**Verdict: PASS for the scope of batch 2262.** Signed by the independent
forest referee (AI, 2026-12-13 UTC). This is an internal mathematical
check, not external peer review, formal verification or a claim of priority.

On nineteen sites with exactly seven diameter endpoints and no
second-distance pair among the other twelve, any counterexample
must have diameter graph a five-vertex path and a disjoint edge,
apart from isolates. With at most five second-distance pairs among
the active sites, every active site must also have a second-distance
neighbor among the twelve. Neither the surviving topology nor
unrestricted nineteen-point rarity is settled by this result.

## Object reviewed

The SHA-256 digests of the reviewed UTF-8 files are:

```
5c5f38ddd31a809ce1916f048b3f3aef60f54d2f9bcbd637a7934c7c51541efb  theorem.md
ceb18344ecc421cc15cdc66669c255f488bbf4fb457faf9f0f63f32dcf91a744  verify.py
9147850577b49eb2459c9ee53182efe3465abae3f927c45c27b8f7fb650ad63d  replay.txt
```

The author checker reproduced its transcript. I checked the twenty
direct references against their pinned repository blobs. The imported
finite classifications, including the nine-site algebraic computations,
are inputs here; I did not rerun those classifications.

## Transfer audit

* Every active site is strict in the whole set by its mate's
  diameter disk. Thus all rays needed at that site fit an open
  semicircle, even if some are outside the angle of the active polygon.
  Inactive sites are within the second length of everyone. No cuts
  makes every inactive-inactive distance strictly lower. These facts
  supply the fan, degree, contact arcs and seven-length budget.
* The global ten-circle exclusion and the qualified nine-site tests
  apply in the stated order. A nine-set omitting the inner diameter
  that already realizes six ranks has used all six available lower
  lengths. The required extensions are strict where the tests demand
  this, within the inactive set, not the entire configuration. For
  three nonvertices the unused third extension need not be strict;
  the separate grid test allowing the center and two specified strict
  extensions cover exactly this difference.
* Good-center projection restricts only partners with spokes.
  The chord-cap and directed transfers compare cyclic orders inside
  the inactive set. They allow unsupported vertices between contacts,
  rejecting a skipped active endpoint only on a cap where the
  short-arc inequality is strict. The sixteen-spoke perimeter test is
  on the strictly convex twelve-set and is not applied in the
  fifteen-spoke nonvertex case.
* Inserting the sterile vertex preserves strictness of the inner
  diameter endpoints because all its distances to the twelve are
  at most that diameter. Smooth contacts are strictly closer. The
  sterile vertex remains strict, but unrelated old vertices may be
  lost. The swap and transversal tests require the appropriate old
  strict subsets **after** deleting the sterile vertex, not a
  thirteen-site convex hull. The directional test uses only the
  preserved endpoints and the sterile vertex. Bracketing uses
  global strictness at the active center, not containment of the
  inactive set inside the active polygon.
* After the degree bound, acyclicity and activity leave component
  sizes 7, 5+2, 4+3 or 3+2+2. The public path, path-plus-star and
  three-star exclusions have the correct hypotheses for the first,
  third and fourth cases respectively.

## Independent finite checks

Run `python3 -IB diagnostic.py` and compare standard output with
[diagnostic.txt](diagnostic.txt). The diagnostic imports no author
code. It grows only meeting-or-crossing diameter sets by compatible
prefixes and adds marks by the two different diagonal tests. It finds
the same 452 and 167 masks for **each** possible sterile label and no
saturated two-sterile mask. Separate inner graph and contact-list
enumerations recover:

* the 827 and 290 surviving sixteen-spoke alignments in 1250,
  each containing the opposite matching and at most one extra
  cyclic step-three edge;
* the 508, 89 and 2 split on the six junctions in 1267, and the
  1,154, 599 and 3 pre-minimum counts in 1271, including the
  three exceptional alignments;
* in 1275, 726 and 364 contact patterns, with 8 and 766 inner
  graphs eligible after the insertion-gap test. There are zero
  eight-label alignments. On nine labels, 58,296 alignments
  become 142 after direction tests and zero after bracketing.

These are necessary-incidence calculations, not tests of exact
realizability. They serve to check the scope transfer, not to
replace the geometric proofs in the pinned references.
