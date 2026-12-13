# A detached outer circle: two rare distances without the center

**Theorem.** Let $n\ge19$ distinct planar sites lie on three occupied circles with a common center $O$ **not** in the set. Let their radii be $u<v<R$ and let $m$ be the minimum distance. If
$$
                              R-v\ge2m ,
$$
then two distinct positive distances each occur on at most $n$ unordered pairs.

**Proof.** If $u\le m$, use the centerless theorem [2071](https://github.com/blakestone-x/math/blob/fecb346370e3c625b9daf4118bf938078dfdb658/Erdos-132-convex-lattice/three-concentric-circles-detached-outer-tiny-inner-2071/theorem.md), including its separately checked equality case.

Suppose $u>m$. Unless
$$
              u=m/(2\sin15^\circ),\qquad v/u=\sqrt2 ,
$$
use [2066, §5](https://github.com/blakestone-x/math/blob/c4cd108f406b5e57fc12dd4f6d8a4dbd9092f12e/Erdos-132-convex-lattice/two-circles-short-rare-distance-2066/theorem.md). Explicitly, the diameter is rare and exceeds $2m$ at these orders. If $m$ is rare we are done. Otherwise the within-circle degree-two bound and $R-v\ge2m$ force a pair at $m$ between the two inner circles. Thus the two-circle minimum is indeed the global one. A rare label in $[m,2m)$ on the two inner circles can gain only pairs internal to the third circle, at most its own population. It is still rare and different from the diameter.

In the excluded profile, apply the [separate staggered-grid proof](profile.md). This case genuinely needs more than an unqualified appeal to short-label rarity: [2066, §§4–5](https://github.com/blakestone-x/math/blob/c4cd108f406b5e57fc12dd4f6d8a4dbd9092f12e/Erdos-132-convex-lattice/two-circles-short-rare-distance-2066/theorem.md) exhibits nineteen such sites with no rare distance in $[m,2m)$. The profile proof instead forces more distinct labels than a sole rare diameter would allow. $\square$

**Scope.** The profile proof also permits the common center **only for those two specified inner radii**. The theorem above requires its absence. The [detached-inner result 2060](https://github.com/blakestone-x/math/blob/0b841ed74c4ffaa71b74d3dd8f8eaae4a2f5404a/Erdos-132-convex-lattice/three-concentric-circles-detached-inner-2060/theorem.md) treats $v-u\ge2m$, with or without the center. Combined, these give two rare distances on three occupied concentric circles without the center whenever at least one adjacent radial gap is at least twice the minimum distance. With fewer than three occupied circles use [2041](https://github.com/blakestone-x/math/blob/88e8ace7e3494f6730f4fbb7290f12f400843f0e/Erdos-132-convex-lattice/two-concentric-circles-all-orders-2041/theorem.md). For orders $5$ through $18$ the general planar results cited in 2041 §§2–3 already suffice. This does not settle other three-circle cases or the unrestricted [Erdős–Pach problem](https://www.erdosproblems.com/132).

The included verifier and replay are for the new [profile proposition](profile.md); the two other branches use the cited independent proof packets.
