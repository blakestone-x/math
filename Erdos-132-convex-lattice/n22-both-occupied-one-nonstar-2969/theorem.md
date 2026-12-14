# Two occupied jumps with one original nonstar at order 22 (2969)

Let \(S\) be 22 distinct planar sites, and call a positive realized distance rare if it occurs on at most 22 original unordered pairs. Normalize the two largest distinct distances to \(D_0>1\) and one. Suppose the original diameter graph is a forest with two nontrivial components, exactly one a nonstar and the other a star (possibly a single edge). A **cut** is an actual unit pair of original diameter-isolates. An ordinary jump is occupied when one of its paired original gaps supports an actual cut, as in [1960 §1][cut].

**Theorem.** If both original jumps are occupied, there are two distinct rare distances. There is no restriction on original pins, true intermediate leaves, cut multiplicity, or which other site selections occur. This theorem does not cover one or zero occupied jumps, two original nonstars, or unrestricted order 22.

The proof uses the original local geometry from the published order-21 [2829][base] nonstar-anchor cohort, with a new exact order-22 certificate. Its two fixed-order deletion tests are **removed in their entirety**. Only the present exact original order and corresponding thresholds are used.

## 1. One actual nonstar selector suffices to cover the roles

Assume there are fewer than two rare distances. The original forest makes \(D_0\) rare, and [2199][forest] gives \(1-d^2<D_0^2-1\) at the original third rank \(d\). Thus every other realized distance has at least 23 original unordered pairs. The original order-22 [2965][normal] gives exactly ten actual distances, with original minimum \(m\), and at least one actual **nonstar** selected pivot \(U\). Choose such a pivot. Its original extreme mates \(L,R\) have a common original diameter-isolate \(Y\) unit from both. Set
\[
 q=UY=m,\qquad x_0=LR,\qquad
 w=\sqrt{D_0^2-1/4}-\sqrt3/2 .
\]
By that theorem \(q>1/13,\ D_0-1<m<w<x_0<2-D_0\), the only realized length at most \(w\) is \(m\), and \(Y\) is not part of any actual cut. The original rich-rank inequalities of [1319][ratio] and the original deficit have the same form as in [2829 §1][base]. The original nonstar retains at least five vertices after suppressing strictly intermediate true leaf mates **only in the order description**, so it has at least four original diameter edges. The exterior star has an actual diameter and gives a fifth. We never remove any original site.

These are precisely the **N** inputs in [2829 §1][base]. In the alternative S there, the marked pivot, not the original forest, is on the star. In this proof S is unnecessary because the actual nonstar selection can always be chosen. This does not assert that there are no selections on the star. We choose one actual cut in **each** occupied jump; the original cut-line lemma puts them in their distinct paired gaps whether or not there are additional cuts in those same gaps.

## 2. Transfer only the local angular and signed-site proofs

Use the nonstar role of [2829 §2][base]. In the original half-turn each of the two actual cuts spends a disjoint \(2\gamma(D_0)\) in its true corresponding jump, with \(\cos\gamma=(3-D_0^2)/(2D_0)\). The marked original nonstar extreme span is in a true consecutive four-edge subpath of that retained component, at an internal or end turn. The other turns in that subpath spend the original Ptolemy lower bounds, with consecutive mate spans having product at least \(D_0(D_0-1)\). Both original role cases are kept when neither is ruled out. The positive arcsine endpoint tests for \(q=1/11\) use only these actual turns, \(x_0<2-D_0\), \(D_0>16/15\) from the original radial relation, and \(x_0\ge q\). They are independent of the original site count. Thus \(q<1/11\); we retain the same closed scaled unit interval \(M=1/q\in[11,13]\).

Use the original signed two-circle atlas of [2829 §§3–4][base]. In \(1/q\) units write \(X=x_0/q\), \(f=\sqrt{M^2-X^2/4}\), and \(H=f+1\). The four original named sites are
\[
       U=(0,0),\quad Y=(1,0),\quad L=(H,X/2),\quad R=(H,-X/2).
\]
Every other actual site has an ordered radial record \(r=UT>s=YT,\ r-s\le1\) and one of the two signed intersection slots. No actual point lies at an unused padded radius. Both signs fit outward; at tangency one sign suffices. The same radial prefix caps of [2829 §3][base] still upper bound the true original candidates. In particular the e-word filter of at least ten cells is necessary for **twenty**, rather than nineteen, original sites other than \(U,Y\), since each record holds at most two distinct points. The full prefix demand is now twenty, and the signed compatibility demand is **eighteen** original other sites outside all four named ones.

The signed-site masks, original extreme-mate tests, opposite exterior diameter, two actual cut candidates, and N path marks are the same as the authenticated [public 2829 N source][base-source]. Each of the true chosen cut edges crosses the actual marked spokes and lies in its actual distinct angular gap; the test permits any additional cut sites. The original distance before normalization is never replaced by a guessed value; the mask covers all true labels and all actual original relevant signs. Interior points forced inactive, same-mate cycle impossibilities, true nonstar attachment role and planar component comparisons are local, not counted on a smaller \(S\). The separate experimental mixed-input option remains disabled. Predicate failure or an effort-limited search cannot be interpreted as a completed negative certificate unless the exact outward decision excludes the entire box.

## 3. Exact order-22 cohort and original counts

The [literal source diff](source.diff) applies to the immutable public N source and introduces only the following changes:
* Demand twenty original radial sites other than \(U,Y\), eighteen signed optional sites, and the compatible-degree lower cutoff seventeen for the true optional clique. The proper coloring and exact recursive branch then ask for eighteen actual optional positions.
* Each nondiameter label needs at least 23 possible original pairs. This is a necessary coarse upper capacity on the candidate slots, not a required local multiplicity on a chosen subset.
* On a possible exact eighteen-slot clique all 22 original sites are represented. The exact Hall union for a set of labels is \(231\) less the number of its complement-supported masks, compared with the sum of the specified 23 demands and the same true diameter demand at least five. Original degree sum for the minimum must be at least 46. The unchanged safe local degree caps are six in general, three for an active that might be a true leaf, and one at an active with two or more forced actual diameter mates: the additional short active neighbors can only be consecutive original true siblings by [2787 A][siblings] and the mixed degree bound is [2797 part 2][matching]. If an original pair's actual rank is uncertain, it remains in all possible allowed masks.
* Both earlier deletion checks (deleting one point and two points from an original size-21 candidate) are wholly deleted, with no substitute. There is **no** reliance on a smaller-population theorem, on one or two sites actually being deletable in a failure, or on projecting these richness bounds to a smaller point subset.

The exact outward replay gives all 11,934 e-words, 82 retained by the coarse tests, 574 closed starting roots, 9,944 splits, maximum depth 22, and zero open boxes. This is the single original nonstar-selector cohort needed in this topology. It establishes the theorem without an exterior-star selector cohort.

## Reproduction

Run the literal frozen sources with Node 20 or newer. No fixed-order deletion mode exists in this file. The arguments describe, in order, the scaled band and the one actual case checked; the two occupied jumps and the nonstar anchor are fixed in this replay.

~~~sh
sha256sum -c 2969.sha256
env -u NODE_OPTIONS -u NODE_PATH -u MAXVIS -u MATCH2797 node verify.js 11 13 2 1 0 | diff -u replay.txt -
~~~

Progress, when printed, is standard error and not part of the certificate. No original label, cut or degree was borrowed from a smaller proof. See the raw hash table for exact antecedents; no claim of external peer review is made.

[base]: https://github.com/blakestone-x/math/blob/a75853964ea912525c042731c2f7deeb6df83a84/Erdos-132-convex-lattice/two-components-both-occupied-2829/theorem.md
[base-source]: https://github.com/blakestone-x/math/blob/a75853964ea912525c042731c2f7deeb6df83a84/Erdos-132-convex-lattice/two-components-both-occupied-2829/nonstar.js
[normal]: https://github.com/blakestone-x/math/blob/94c0745c2ba1ae9232c6998b49ca1d3962dcf921/Erdos-132-convex-lattice/n22-one-nonstar-normal-form-2965/theorem.md
[cut]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[ratio]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
